#ifndef FFT_BENCHMARK_H
#define FFT_BENCHMARK_H

#include <stdint.h>
#include "arm_math.h"
#include "tim.h"

#define NO_OF_MEASUREMENTS	10U	//Number of 1-second measurement series

//Structure for benchmark results
typedef struct {
    uint32_t status;						//0=success, 1=FFT initialisation error
    uint32_t  counts[NO_OF_MEASUREMENTS];	//number of FFT+mag calculations per 1s window
	float32_t mean_fft_per_sec;				//average throughput in calculations per second
    float32_t single_run_us;				//derived average execution time per single run in microseconds
    uint32_t peak_bin;						//index of highest amplitude band (expected:: 5)
    float32_t peak_val;						//main band amplitude (1 kHz) */
    float32_t bin80_val;					//band no. 80 amplitude (15 kHz, theoretical value: 64.0)
} fft_bench_result_t;

extern volatile fft_bench_result_t fft_result;

void fft_benchmark_run(TIM_HandleTypeDef *timer);

#endif /* FFT_BENCHMARK_H */
