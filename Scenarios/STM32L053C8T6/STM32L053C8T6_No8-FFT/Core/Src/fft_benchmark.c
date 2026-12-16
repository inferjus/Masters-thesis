#include <string.h>
#include "fft_benchmark.h"
#include "main.h"

//test parameters
#define FFT_SIZE             256U     //transform size (it has to be a power of 2)
#define SAMPLE_RATE_HZ       48000.0f //test signal sampling frequency
#define BENCHMARK_ITERATIONS 1000U    //number of loops to average sysTick measurement

static float32_t fft_ref_signal[FFT_SIZE];		//reference input signal (inviolable)
static float32_t fft_work_buf[FFT_SIZE];		//working buffer
static float32_t fft_complex_out[FFT_SIZE];		//FFT complex output [Re0, Im0, Re1, Im1...]
static float32_t fft_magnitude[FFT_SIZE / 2];	//amplitude spectrum modulus (half of spectrum)

//results
volatile fft_bench_result_t fft_result = {0};

void fft_benchmark_run(void) {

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
        fft_ref_signal[n] = arm_sin_f32(2.0f * PI * 1000.0f * t) + 0.5f * arm_sin_f32(2.0f * PI * 15000.0f * t);
    }

    /* The benchmark */
    /* The measurement is based on SysTick (1ms resolution).
     * Performing 1000 iterations allows to get a resolution
     * of 1us per single run without use of additional timers.
     */
    uint32_t start_tick = HAL_GetTick();

    for (uint32_t i = 0; i < BENCHMARK_ITERATIONS; i++) {
    	//copy reference signal to work buffer to ensure exact same data every iteration
        memcpy(fft_work_buf, fft_ref_signal, sizeof(fft_ref_signal));

        //calculate the real Fourier transform
        arm_rfft_fast_f32(&rfft_inst, fft_work_buf, fft_complex_out, 0);

        //spectrum modulus calculation: |X[k]|=sqrt(Re^2 + Im^2) for N/2 bands
        arm_cmplx_mag_f32(fft_complex_out, fft_magnitude, FFT_SIZE / 2U);
    }

    uint32_t elapsed_ms = HAL_GetTick() - start_tick;


    /* Spectrum validation */
    /* Maximum is being looked for, omitting the DC component (index 0).
     */
    uint32_t max_idx = 0;
    float32_t max_val = 0.0f;
    arm_max_f32(&fft_magnitude[1], (FFT_SIZE / 2U) - 1U, &max_val, &max_idx);

    fft_result.status        = 0U;
    fft_result.total_time_ms = elapsed_ms;
    fft_result.single_run_us = ((float32_t)elapsed_ms * 1000.0f) / (float32_t)BENCHMARK_ITERATIONS;
    fft_result.peak_bin      = max_idx + 1U;       //+1 because of search beginning at index [1]
    fft_result.peak_val      = max_val;
    fft_result.bin80_val     = fft_magnitude[80];  //control reading for 15 kHz (~64.0)
}
