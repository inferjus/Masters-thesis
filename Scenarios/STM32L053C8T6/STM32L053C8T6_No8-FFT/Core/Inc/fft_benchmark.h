#ifndef FFT_BENCHMARK_H
#define FFT_BENCHMARK_H

#include <stdint.h>
#include "arm_math.h"

//Structure for benchmark results
typedef struct {
    uint32_t status;          //0 = cussess, 1 = FFT initialisation error
    uint32_t total_time_ms;   //total iteration time execution in milliseconds
    float32_t single_run_us;  //average single transform time + spectrum modulus in microseconds
    uint32_t peak_bin;        //index of highest amplitude band (expected:: 5)
    float32_t peak_val;       //main band amplitude (1 kHz) */
    float32_t bin80_val;      //band no 80 amplitude (15 kHz, theoretical value: 64.0)
} fft_bench_result_t;

extern volatile fft_bench_result_t fft_result;

void fft_benchmark_run(void);

#endif /* FFT_BENCHMARK_H */
