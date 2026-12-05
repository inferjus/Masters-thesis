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

/* Division efficiency
 * Things to remember:
 * 	-Do not divide by constant number to avoid compiler optimising
 * 	 division into multiplication and bit shift;
 * 	-Do not divide by 0;
 * 	-Dividend should be 32 bits wide and both dividend and divisor should
 * 	 depend on the quotient from previous division iteration.
 */
__attribute__((noinline))
void Benchmark_Div32(void);

/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */

#define NO_OF_MEASUREMENTS	100

uint32_t counter = 0;
volatile uint8_t done = 0; //it's defined as volatile because it's used inside of interrupt. || When it is not volatile, counter gets incremented to higher values. You can check .s files to see the difference in the number of instructions used in loop.
uint32_t measurements[NO_OF_MEASUREMENTS]={0};
volatile uint32_t sink=0; //forces -O3 to store calculations
uint64_t sum=0;
double average=0.0;

/* USER CODE END 0 */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{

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

  Benchmark_Div32();

  HAL_ResumeTick();

  //calculate average
  for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
    sum+=measurements[i];
  }
  //average number of full divide iterations per second
  average=(double)sum/NO_OF_MEASUREMENTS;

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

/* Checks how many 32-bit unsigned divide operations can be performed per second */
__attribute__((noinline))
void Benchmark_Div32(void) {
    for (uint8_t i = 0; i < NO_OF_MEASUREMENTS; i++) {
        uint32_t dividend = 0x87654321UL + i;
        uint32_t divisor  = 3U + (i << 1); //initial non-zero odd divisor
        uint32_t quotient = 0;

        counter = 0;
        done = 0;

        HAL_LPTIM_Counter_Start_IT(&hlptim1, 32768 - 1);

        while (!done) {
            /* Cortex-M3/M4/M7 use hardware UDIV (unsigned divide) instruction.
             * Cortex-M0+ uses software __aeabi_uidiv instruction.
             */
            quotient = dividend / divisor;

            /* To keep dividend above 0, quotient is left-shifted by 16 and XORed with dividend,
             *  then increased by golden ratio constant - 0x9E3779B9 (it could be any other number
             *  that is odd, has non-zero bits set in both of its 16-bit halfwords and keeps
             *  dividend high).
             * To keep divisor below 2^16 and thus less than dividend (to avoid quotient equal to 0),
             *  AND 0xFFFF mask is used and Least Significant Bit is set to 1 to ensure divisor is not 0.
             */
            dividend = (dividend ^ (quotient << 16)) + 0x9E3779B9UL;
            divisor  = ((divisor + quotient) & 0xFFFFU) | 1U;

            counter++;
        }

        /* Dividend, divisor and quotient are XORed and stored in 'sink' to make
		 *  compiler think they are not a dead code and to not optimise them out.
		 */
        sink = dividend ^ divisor ^ quotient;
        measurements[i] = counter;
    }
}

/* TODO Check out 64-bit division - no Cortex-M4 has hardware 64-bit partitioning
 *  and will be forced to use __aeabi_uldivmod instead of ALU.
 */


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
