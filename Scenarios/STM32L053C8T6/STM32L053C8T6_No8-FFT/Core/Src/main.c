/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Main program body
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2026 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */

/* --- FFT --- */
/* Fast Fourier Transform - a fast algorithm used to compute Discrete Fourier Transform.
 *
 * Discrete Fourier Transform - discrete version of Fourier transform which converts
 * 	finite sequence of numbers into sequence of the same length that consists of
 * 	complex values (Re, Im) encoding phase and amplitude of each frequency components.
 *
 * Fourier transform - an integral transform that decomposes input function into
 * 	an output function which describes various frequencies input function
 * 	consists of.
 *
 *
 * Direct evaluation of DFT requires O(N^2) operations, as for N samples there are
 * 	N outputs, each one of them requires a sum of N terms.
 * 	FFT algorithms are faster, as they compute the same results in O(N log2 N) operations.
 */

/* --- Benchmark --- */
/* Benchmark created for this scenario measures throughput, i.e. how many signal frames
 * 	can be fully processed within a 1 second window, measured by a hardware Timer.
 *	1. 'rfft_inst' stucture is initialised by storing pointers to RFFT Twiddle factors
 * 		and internal CFFT structure consisting of 128 Re/Im pairs.
 * 		CFFT structure would consist of 256 real samples, but thanks to Real FFT algorithm
 * 		'arm_rfft_fast_f32' and the fact input is purely real, 'arm_rfft_fast_f32'
 *   	packs 256 real samples into 128 complex pairs.
 *	2. A reference signal 'fft_ref_signal' of 256 samples is generated. It consists of
 * 		two sinusoids and follows the signal used in AN4841 Application Note
 * 		("Digital signal processing for STM32 microcontrollers using CMSIS").
 * 	3. Hardware Timer is prepared. It operates at a frequency of 10 kHz.
 * 		After it's started, loop of processing pipelines begins	and is repeated
 * 		NO_OF_MEASUREMENTS times. Once the Timer fires an interrupt after 1 second of working
 * 		it stops, sets 'done' flag, loop is stopped and number of fully processed signals
 * 		is recorded (including the one being computed while Timer fires an interrupt).
 * 	4. The processing pipeline iteration consists of four operations:
 * 		4.1. copying 'fft_ref_signal' to working buffer, so every iteration computes
 * 				the exact same data;
 * 		4.2. computing the forward Real FFT;
 * 		4.3. computing the magnitude spectrum sqrt(Re^2 + Im^2) for the first half of
 *				the spectrum (128 bins = FFT_SIZE / 2);
 * 		4.4. incrementing counter of fully processed frames.
 * 	5. Final validation and metrics are calculated (using the last iteration's spectrum):
 * 		5.1. 'arm_max_f32' finds the dominant peak amplitude and its index in
 * 				'fft_magnitude[1..127]'. Since the 1kHz wave has amplitude 1.0,
 * 				stronget than 15KHz wave's amplitude of 0.5, expected 'peak_bin' is
 * 				at bin 5, ~1kHz at 187.5Hz/bin (5 * 187.5Hz = 937.5Hz ≈ 1kHz);
 * 		5.2. average number of pipelines per second 'mean_fft_per_sec' is calculated;
 * 		5.3. time of single pipeline 'single_run_us' is estimated;
 * 		5.4. 'bin80_val' reads 'fft_magnitude[80]' (15000 / 187.5 = bin 80.0).
 * 				Because 15 kHz fits an exact integer number of periods (80) into the 256-sample
 * 				window, it has no self-leakage and verifies both high-frequency placement
 * 				and amplitude scaling (expected: 0.5 * 128 = 64.0; measured ~63.71 due to
 * 				the minor leakage tail from 1kHz).
 */

/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"
#include "tim.h"
#include "gpio.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */

#include "fft_benchmark.h"

/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */

/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */

/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/

/* USER CODE BEGIN PV */

/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
/* USER CODE BEGIN PFP */

/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */

/* USER CODE END 0 */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void) {

  /* USER CODE BEGIN 1 */

  /* USER CODE END 1 */

  /* MCU Configuration--------------------------------------------------------*/

  /* Reset of all peripherals, Initializes the Flash interface and the Systick. */
  HAL_Init();

  /* USER CODE BEGIN Init */

  /* USER CODE END Init */

  /* Configure the system clock */
  SystemClock_Config();

  /* USER CODE BEGIN SysInit */

  /* USER CODE END SysInit */

  /* Initialize all configured peripherals */
  MX_GPIO_Init();
  MX_TIM2_Init();
  /* USER CODE BEGIN 2 */

  fft_benchmark_run(&htim2);

  asm("NOP");

  /* USER CODE END 2 */

  /* Infinite loop */
  /* USER CODE BEGIN WHILE */
  while (1)
  {
    /* USER CODE END WHILE */

    /* USER CODE BEGIN 3 */
  }
  /* USER CODE END 3 */
}

/**
  * @brief System Clock Configuration
  * @retval None
  */
void SystemClock_Config(void)
{
  RCC_OscInitTypeDef RCC_OscInitStruct = {0};
  RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};

  /** Configure the main internal regulator output voltage
  */
  __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);

  /** Initializes the RCC Oscillators according to the specified parameters
  * in the RCC_OscInitTypeDef structure.
  */
  RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSE;
  RCC_OscInitStruct.HSEState = RCC_HSE_ON;
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
  RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSE;
  RCC_OscInitStruct.PLL.PLLMUL = RCC_PLLMUL_4;
  RCC_OscInitStruct.PLL.PLLDIV = RCC_PLLDIV_2;
  if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
  {
    Error_Handler();
  }

  /** Initializes the CPU, AHB and APB buses clocks
  */
  RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
                              |RCC_CLOCKTYPE_PCLK1|RCC_CLOCKTYPE_PCLK2;
  RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
  RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
  RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV1;
  RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;

  if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_1) != HAL_OK)
  {
    Error_Handler();
  }
}

/* USER CODE BEGIN 4 */

/* USER CODE END 4 */

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
  /* USER CODE BEGIN Error_Handler_Debug */
  /* User can add his own implementation to report the HAL error return state */
  __disable_irq();
  while (1)
  {
  }
  /* USER CODE END Error_Handler_Debug */
}
#ifdef USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
  /* USER CODE BEGIN 6 */
  /* User can add his own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
  /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */
