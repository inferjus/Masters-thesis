#include <string.h>
#include "fft_benchmark.h"
#include "main.h"

//test parameters
#define FFT_SIZE				256U		//transform size (it has to be a power of 2)
#define SAMPLE_RATE_HZ			48000.0f	//test signal sampling frequency

static float32_t fft_ref_signal[FFT_SIZE];		//reference input signal (inviolable)
static float32_t fft_work_buf[FFT_SIZE];		//working buffer
static float32_t fft_complex_out[FFT_SIZE];		//FFT complex output [Re0, Im0, Re1, Im1...]
static float32_t fft_magnitude[FFT_SIZE / 2];	//amplitude spectrum modulus (half of spectrum)


//timer interrupt variables and callback
static TIM_HandleTypeDef *bench_timer = NULL;
static volatile uint8_t done = 0U;	// Set to 1 by TIM2 ISR after 1.000 s

//Timer Period Elapsed Callback triggered every 1s
void HAL_TIM_PeriodElapsedCallback(TIM_HandleTypeDef *htim) {
    if ((bench_timer != NULL) && (htim->Instance == bench_timer->Instance)) {
        HAL_TIM_Base_Stop_IT(htim);
        done = 1U;
    }
}

//results
volatile fft_bench_result_t fft_result = {0};


#warning "Remember to configure your hardware timer to count 10k ticks per second."
void fft_benchmark_run(TIM_HandleTypeDef *timer) {

	bench_timer = timer;

    /* FFT structure initialisation */
    /* arm_rfft_fast_init_256_f32 is used instead of arm_rfft_fast_init_f32()
     * so the linker saves FLASH memory and stores only arrays of coefficients
     * for 256 samples.
     * For example, STM32L053C8T6 is overflowed by 32.08kB when arm_rfft_fast_init_f32() is used.
     */
    arm_rfft_fast_instance_f32 rfft_inst;

    if (arm_rfft_fast_init_256_f32(&rfft_inst) != ARM_MATH_SUCCESS) {
        fft_result.status = 1U;
        return;
    }


    /* Generating synthetic test signal */
    /* Signal consists of two sinusoids (just like in AN4841 Application Note):
     * 1) f1=1kHz,	amplitude=1.0	->	band k= 1000/(48000/256)=5.33 (bin 5)
     * 2) f2=15kHz,	amplitude=0.5	->	band k=15000/(48000/256)=80.0 (bin 80)
     */
    for (uint32_t n = 0; n < FFT_SIZE; n++) {
        float32_t t = (float32_t)n / SAMPLE_RATE_HZ;
        fft_ref_signal[n] = arm_sin_f32(2.0f*PI*1000.0f*t) + 0.5f*arm_sin_f32(2.0f*PI*15000.0f*t);
    }

    /* The benchmark */
    /* Benchmark measures calculations performed per second.
     */

    //timer initialisation function can raise interrupt flag without it ever occurring.
    //It can be cleared manually to ensure interrupt routine doesn't get executed prematurely.
    __HAL_TIM_CLEAR_FLAG(timer, TIM_FLAG_UPDATE);

    uint64_t total_counts = 0ULL;

	for (uint16_t i = 0U; i < NO_OF_MEASUREMENTS; i++) {
		uint32_t counter = 0U;
		done = 0U;

		//reset timer counter to ensure interrupt fires at the correct time
		__HAL_TIM_SET_COUNTER(timer, 0U);

		//start generic timer interrupt (fires after 10000 ticks)
		HAL_TIM_Base_Start_IT(timer);

		//count complete signal processing pipelines until 1 second elapses
		while (!done) {
			//copy reference signal to work buffer to ensure exact same data every iteration
			memcpy(fft_work_buf, fft_ref_signal, sizeof(fft_ref_signal));

			//compute forward Real FFT
			arm_rfft_fast_f32(&rfft_inst, fft_work_buf, fft_complex_out, 0);

			//compute magnitude spectrum: |X[k]|=sqrt(Re^2 + Im^2)
			arm_cmplx_mag_f32(fft_complex_out, fft_magnitude, FFT_SIZE / 2U);

			counter++;

			/* when timer stops, the last loop iteration is completed and
			   taken into account by 'counter' */
		}

		fft_result.counts[i] = counter;
		total_counts += counter;
	}


    /* Spectrum validation */
    /* Maximum is being looked for, omitting the DC component (index 0).
     */
    uint32_t max_idx = 0U;
    float32_t max_val = 0.0f;
    arm_max_f32(&fft_magnitude[1], (FFT_SIZE / 2U) - 1U, &max_val, &max_idx);

    fft_result.status           = 0U;
	fft_result.mean_fft_per_sec = (float32_t)total_counts / (float32_t)NO_OF_MEASUREMENTS;
	fft_result.single_run_us    = (fft_result.mean_fft_per_sec > 0.0f)
								? (1000000.0f / fft_result.mean_fft_per_sec)
								: 0.0f;
	fft_result.peak_bin         = max_idx + 1U;       //+1 because search started at index [1]
	fft_result.peak_val         = max_val;
	fft_result.bin80_val        = fft_magnitude[80];  //control reading for 15 kHz (~64.0)
}
