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
/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"
#include "lptim.h"
#include "gpio.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */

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

/* Single precision floating point operations
 * Things to remember:
 *  -C language treats 0.0 as double and 0.0f as float;
 *  -Division is way more demanding than other operations
 *   on floating point values.
 */
__attribute__((noinline))
void Benchmark_Float32(void);

/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */

#define NO_OF_MEASUREMENTS	100

uint32_t counter = 0;
volatile uint8_t done = 0; //it's defined as volatile because it's used inside of interrupt. || When it is not volatile, counter gets incremented to higher values. You can check .s files to see the difference in the number of instructions used in loop.
uint32_t measurements[NO_OF_MEASUREMENTS]={0};
volatile float sink_f=0.0f; //forces -O3 to store calculations
uint64_t sum=0;
double average=0.0;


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
  MX_LPTIM1_Init();
  /* USER CODE BEGIN 2 */

  //suspend SysTick interrupts to not waste time and cycles of CPU
  HAL_SuspendTick();

  Benchmark_Float32();

  HAL_ResumeTick();

  //calculate average
  for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
    sum+=measurements[i];
  }

  average=(double)sum/NO_OF_MEASUREMENTS; //average number of full divide iterations per second

  asm("NOP");

  /* USER CODE END 2 */

  /* Infinite loop */
  /* USER CODE BEGIN WHILE */
  while (1) {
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
  RCC_PeriphCLKInitTypeDef PeriphClkInit = {0};

  /** Configure the main internal regulator output voltage
  */
  __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);

  /** Configure LSE Drive Capability
  */
  HAL_PWR_EnableBkUpAccess();
  __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);

  /** Initializes the RCC Oscillators according to the specified parameters
  * in the RCC_OscInitTypeDef structure.
  */
  RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI|RCC_OSCILLATORTYPE_LSE;
  RCC_OscInitStruct.LSEState = RCC_LSE_ON;
  RCC_OscInitStruct.HSIState = RCC_HSI_ON;
  RCC_OscInitStruct.HSICalibrationValue = RCC_HSICALIBRATION_DEFAULT;
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
  RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSI;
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
  PeriphClkInit.PeriphClockSelection = RCC_PERIPHCLK_LPTIM1;
  PeriphClkInit.LptimClockSelection = RCC_LPTIM1CLKSOURCE_LSE;

  if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
  {
    Error_Handler();
  }
}

/* USER CODE BEGIN 4 */

void HAL_LPTIM_AutoReloadMatchCallback(LPTIM_HandleTypeDef *hlptim) {
    HAL_LPTIM_Counter_Stop_IT(&hlptim1);
    done = 1;
}

/* Checks the number of subtraction, multiplication, addition and division
 *  operations performed per second.
 * Logistic map is also used.
*/
__attribute__((noinline))
void Benchmark_Float32(void) {
    for (uint8_t i = 0; i < NO_OF_MEASUREMENTS; i++) {

        /* 'u' has to be a value in range (0.0, 1.0).
         *  Setting it to 0.0f or 1.0f would result in calculations returning 0.
         */
        float u   = 0.123456f + (float)i * 0.005f;
        float acc = 1.0f; //1.0f instead of 0.0 to avoid 0 in first iteration of calculations

        counter = 0;
        done = 0;

        /* r ϵ [0;1]		- 'u' decreases and converges to 0
         * r ϵ (1;3]		- 'u' stabilizes at one constant number equal to 1-(1/r)
         * r ϵ (3;≈3.57]	- 'u' starts jumping cyclically between 2, then 4, 8, etc.
         * r ϵ (≈3.57,4)	- 'u' constantly oscillates in a way resembling a pseudorandom generator
         */
        const float r=3.9f;

        HAL_LPTIM_Counter_Start_IT(&hlptim1, 32768 - 1);

        while (!done) {
        	/* Logistic map: Un+1=R*Un*(1-Un)
        	 * Chaotic logistic map (r=3.9f) keeps 'u' oscillating in range [0.095, 0.975],
                preventing fixed-point convergence, subnormals, Inf, or NaN.
             */
            u = r * u * (1.0f - u);

            /* Multiplication, addition, and division combined.
             *  Division is many times more demanding than other operations.
             *  adding 0.5f to 'u' prevents denominator from approching 0.
             *  Multiplying 'acc' by 0.5f keeps 'acc' from reaching float maximum value.
             */
            acc = (acc * 0.5f) + (1.5f / (u + 0.5f));

            counter++;
        }

        /* Save 'u' and 'acc' variables to 'sink_f' to prevent dead-code optimisation */
        sink_f = u + acc;
        measurements[i] = counter;
    }
}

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
