	.cpu cortex-m0plus
	.arch armv6s-m
	.fpu softvfp
	.eabi_attribute 20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute 21, 1	@ Tag_ABI_FP_exceptions
	.eabi_attribute 23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute 24, 1	@ Tag_ABI_align8_needed
	.eabi_attribute 25, 1	@ Tag_ABI_align8_preserved
	.eabi_attribute 26, 1	@ Tag_ABI_enum_size
	.eabi_attribute 30, 2	@ Tag_ABI_optimization_goals
	.eabi_attribute 34, 0	@ Tag_CPU_unaligned_access
	.eabi_attribute 18, 4	@ Tag_ABI_PCS_wchar_t
	.file	"main.c"
@ GNU C11 (GNU Tools for STM32 14.3.rel1.20251027-0700) version 14.3.1 20250623 (arm-none-eabi)
@	compiled by GNU C version 7.3-win32 20180312, GMP version 6.2.1, MPFR version 3.1.6, MPC version 1.0.3, isl version isl-0.15-1-g835ea3a-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mcpu=cortex-m0plus -mfloat-abi=soft -mthumb -march=armv6s-m -g3 -O3 -std=gnu11 -ffunction-sections -fdata-sections -fstack-usage -fcyclomatic-complexity -ftls-model=local-exec
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "../Core/Src/main.c"
	.section	.text.SystemClock_Config,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	SystemClock_Config
	.syntax unified
	.code	16
	.thumb_func
	.type	SystemClock_Config, %function
SystemClock_Config:
.LFB48:
	.loc 1 57655 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 112
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 57656 3 view .LVU1
@ ../Core/Src/main.c:57655: {
	.loc 1 57655 1 is_stmt 0 view .LVU2
	push	{r4, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
	sub	sp, sp, #112	@,,
	.cfi_def_cfa_offset 120
@ ../Core/Src/main.c:57656:   RCC_OscInitTypeDef RCC_OscInitStruct = {0};
	.loc 1 57656 22 view .LVU3
	movs	r2, #56	@,
	movs	r1, #0	@,
	add	r0, sp, #56	@ tmp189,,
	bl	memset		@
.LVL0:
	.loc 1 57657 3 is_stmt 1 view .LVU4
@ ../Core/Src/main.c:57657:   RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};
	.loc 1 57657 22 is_stmt 0 view .LVU5
	movs	r2, #20	@,
	movs	r1, #0	@,
	mov	r0, sp	@,
	bl	memset		@
.LVL1:
	.loc 1 57658 3 is_stmt 1 view .LVU6
@ ../Core/Src/main.c:57658:   RCC_PeriphCLKInitTypeDef PeriphClkInit = {0};
	.loc 1 57658 28 is_stmt 0 view .LVU7
	movs	r2, #36	@,
	movs	r1, #0	@,
	add	r0, sp, #20	@ tmp190,,
	bl	memset		@
.LVL2:
	.loc 1 57662 3 is_stmt 1 view .LVU8
@ ../Core/Src/main.c:57662:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 57662 153 is_stmt 0 view .LVU9
	movs	r3, #128	@ tmp140,
@ ../Core/Src/main.c:57662:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 57662 120 view .LVU10
	ldr	r1, .L9	@ tmp137,
@ ../Core/Src/main.c:57662:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 57662 128 view .LVU11
	ldr	r4, .L9+4	@ tmp139,
@ ../Core/Src/main.c:57662:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 57662 120 view .LVU12
	ldr	r2, [r1]	@ _1, MEM[(struct PWR_TypeDef *)1073770496B].CR
@ ../Core/Src/main.c:57662:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 57662 153 view .LVU13
	lsls	r3, r3, #4	@ tmp140, tmp140,
@ ../Core/Src/main.c:57662:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 57662 128 view .LVU14
	ands	r2, r4	@ _2, tmp139
@ ../Core/Src/main.c:57662:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 57662 153 view .LVU15
	orrs	r3, r2	@ _3, _2
@ ../Core/Src/main.c:57662:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 57662 63 view .LVU16
	str	r3, [r1]	@ _3, MEM[(struct PWR_TypeDef *)1073770496B].CR
	.loc 1 57666 3 is_stmt 1 view .LVU17
	bl	HAL_PWR_EnableBkUpAccess		@
.LVL3:
	.loc 1 57667 3 view .LVU18
@ ../Core/Src/main.c:57667:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 57667 155 is_stmt 0 view .LVU19
	ldr	r2, .L9+8	@ tmp142,
@ ../Core/Src/main.c:57680:   if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
	.loc 1 57680 7 view .LVU20
	add	r0, sp, #56	@ tmp191,,
@ ../Core/Src/main.c:57667:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 57667 155 view .LVU21
	ldr	r3, [r2, #80]	@ _4, MEM[(struct RCC_TypeDef *)1073876992B].CSR
@ ../Core/Src/main.c:57667:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 57667 189 view .LVU22
	ands	r3, r4	@ _5, tmp139
@ ../Core/Src/main.c:57667:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 57667 81 view .LVU23
	str	r3, [r2, #80]	@ _5, MEM[(struct RCC_TypeDef *)1073876992B].CSR
	.loc 1 57672 3 is_stmt 1 view .LVU24
@ ../Core/Src/main.c:57672:   RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI|RCC_OSCILLATORTYPE_LSE;
	.loc 1 57672 36 is_stmt 0 view .LVU25
	movs	r3, #6	@ tmp146,
@ ../Core/Src/main.c:57673:   RCC_OscInitStruct.LSEState = RCC_LSE_ON;
	.loc 1 57673 30 view .LVU26
	movs	r2, #128	@ tmp147,
@ ../Core/Src/main.c:57672:   RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI|RCC_OSCILLATORTYPE_LSE;
	.loc 1 57672 36 view .LVU27
	str	r3, [sp, #56]	@ tmp146, RCC_OscInitStruct.OscillatorType
	.loc 1 57673 3 is_stmt 1 view .LVU28
	.loc 1 57674 3 view .LVU29
@ ../Core/Src/main.c:57673:   RCC_OscInitStruct.LSEState = RCC_LSE_ON;
	.loc 1 57673 30 is_stmt 0 view .LVU30
	movs	r3, #1	@,
	lsls	r2, r2, #1	@ tmp147, tmp147,
	str	r2, [sp, #64]	@ tmp147, MEM <vector(2) long unsigned int> [(long unsigned int *)&RCC_OscInitStruct + 8B]
	str	r3, [sp, #68]	@ tmp147,
	.loc 1 57675 3 is_stmt 1 view .LVU31
@ ../Core/Src/main.c:57675:   RCC_OscInitStruct.HSICalibrationValue = RCC_HSICALIBRATION_DEFAULT;
	.loc 1 57675 41 is_stmt 0 view .LVU32
	movs	r3, #16	@ tmp149,
	str	r3, [sp, #72]	@ tmp149, RCC_OscInitStruct.HSICalibrationValue
	.loc 1 57676 3 is_stmt 1 view .LVU33
@ ../Core/Src/main.c:57676:   RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
	.loc 1 57676 34 is_stmt 0 view .LVU34
	subs	r3, r3, #14	@ tmp151,
	str	r3, [sp, #96]	@ tmp151, RCC_OscInitStruct.PLL.PLLState
	.loc 1 57677 3 is_stmt 1 view .LVU35
@ ../Core/Src/main.c:57677:   RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSI;
	.loc 1 57677 35 is_stmt 0 view .LVU36
	movs	r3, #0	@ tmp153,
	str	r3, [sp, #100]	@ tmp153, RCC_OscInitStruct.PLL.PLLSource
	.loc 1 57678 3 is_stmt 1 view .LVU37
@ ../Core/Src/main.c:57678:   RCC_OscInitStruct.PLL.PLLMUL = RCC_PLLMUL_4;
	.loc 1 57678 32 is_stmt 0 view .LVU38
	movs	r3, #128	@ tmp155,
	lsls	r3, r3, #11	@ tmp155, tmp155,
	str	r3, [sp, #104]	@ tmp155, RCC_OscInitStruct.PLL.PLLMUL
	.loc 1 57679 3 is_stmt 1 view .LVU39
@ ../Core/Src/main.c:57679:   RCC_OscInitStruct.PLL.PLLDIV = RCC_PLLDIV_2;
	.loc 1 57679 32 is_stmt 0 view .LVU40
	movs	r3, #128	@ tmp157,
	lsls	r3, r3, #15	@ tmp157, tmp157,
	str	r3, [sp, #108]	@ tmp157, RCC_OscInitStruct.PLL.PLLDIV
	.loc 1 57680 3 is_stmt 1 view .LVU41
@ ../Core/Src/main.c:57680:   if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
	.loc 1 57680 7 is_stmt 0 view .LVU42
	bl	HAL_RCC_OscConfig		@
.LVL4:
@ ../Core/Src/main.c:57680:   if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
	.loc 1 57680 6 discriminator 1 view .LVU43
	cmp	r0, #0	@ tmp159,
	beq	.L2		@,
	.loc 1 57682 5 is_stmt 1 view .LVU44
.LBB16:
.LBI16:
	.loc 1 57720 6 view .LVU45
	.loc 1 57724 3 view .LVU46
.LBB17:
.LBI17:
	.file 2 "../Drivers/CMSIS/Include/cmsis_gcc.h"
	.loc 2 140 51 view .LVU47
.LBB18:
	.loc 2 142 3 view .LVU48
	.syntax divided
@ 142 "../Drivers/CMSIS/Include/cmsis_gcc.h" 1
	cpsid i	
@ 0 "" 2
	.thumb
	.syntax unified
.L3:
.LBE18:
.LBE17:
	.loc 1 57725 3 view .LVU49
	.loc 1 57727 3 view .LVU50
	.loc 1 57725 9 view .LVU51
	.loc 1 57725 3 view .LVU52
	.loc 1 57727 3 view .LVU53
	.loc 1 57725 9 view .LVU54
	b	.L3		@
.L2:
.LBE16:
	.loc 1 57687 3 view .LVU55
@ ../Core/Src/main.c:57687:   RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
	.loc 1 57687 31 is_stmt 0 view .LVU56
	movs	r3, #15	@ tmp162,
@ ../Core/Src/main.c:57690:   RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
	.loc 1 57690 35 view .LVU57
	str	r0, [sp, #8]	@ tmp159, RCC_ClkInitStruct.AHBCLKDivider
@ ../Core/Src/main.c:57687:   RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
	.loc 1 57687 31 view .LVU58
	str	r3, [sp]	@ tmp162, RCC_ClkInitStruct.ClockType
	.loc 1 57689 3 is_stmt 1 view .LVU59
@ ../Core/Src/main.c:57691:   RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV1;
	.loc 1 57691 36 is_stmt 0 view .LVU60
	str	r0, [sp, #12]	@ tmp159, RCC_ClkInitStruct.APB1CLKDivider
@ ../Core/Src/main.c:57689:   RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
	.loc 1 57689 34 view .LVU61
	subs	r3, r3, #12	@ tmp164,
@ ../Core/Src/main.c:57692:   RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;
	.loc 1 57692 36 view .LVU62
	str	r0, [sp, #16]	@ tmp159, RCC_ClkInitStruct.APB2CLKDivider
@ ../Core/Src/main.c:57694:   if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_1) != HAL_OK)
	.loc 1 57694 7 view .LVU63
	movs	r1, #1	@,
	mov	r0, sp	@,
@ ../Core/Src/main.c:57689:   RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
	.loc 1 57689 34 view .LVU64
	str	r3, [sp, #4]	@ tmp164, RCC_ClkInitStruct.SYSCLKSource
	.loc 1 57690 3 is_stmt 1 view .LVU65
	.loc 1 57691 3 view .LVU66
	.loc 1 57692 3 view .LVU67
	.loc 1 57694 3 view .LVU68
@ ../Core/Src/main.c:57694:   if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_1) != HAL_OK)
	.loc 1 57694 7 is_stmt 0 view .LVU69
	bl	HAL_RCC_ClockConfig		@
.LVL5:
@ ../Core/Src/main.c:57694:   if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_1) != HAL_OK)
	.loc 1 57694 6 discriminator 1 view .LVU70
	cmp	r0, #0	@ tmp182,
	beq	.L4		@,
	.loc 1 57696 5 is_stmt 1 view .LVU71
.LBB19:
.LBI19:
	.loc 1 57720 6 view .LVU72
	.loc 1 57724 3 view .LVU73
.LBB20:
.LBI20:
	.loc 2 140 51 view .LVU74
.LBB21:
	.loc 2 142 3 view .LVU75
	.syntax divided
@ 142 "../Drivers/CMSIS/Include/cmsis_gcc.h" 1
	cpsid i	
@ 0 "" 2
	.thumb
	.syntax unified
.L5:
.LBE21:
.LBE20:
	.loc 1 57725 3 view .LVU76
	.loc 1 57727 3 view .LVU77
	.loc 1 57725 9 view .LVU78
	.loc 1 57725 3 view .LVU79
	.loc 1 57727 3 view .LVU80
	.loc 1 57725 9 view .LVU81
	b	.L5		@
.L4:
.LBE19:
	.loc 1 57698 3 view .LVU82
@ ../Core/Src/main.c:57698:   PeriphClkInit.PeriphClockSelection = RCC_PERIPHCLK_LPTIM1;
	.loc 1 57698 38 is_stmt 0 view .LVU83
	movs	r3, #128	@ tmp175,
	str	r3, [sp, #20]	@ tmp175, PeriphClkInit.PeriphClockSelection
	.loc 1 57699 3 is_stmt 1 view .LVU84
@ ../Core/Src/main.c:57699:   PeriphClkInit.LptimClockSelection = RCC_LPTIM1CLKSOURCE_LSE;
	.loc 1 57699 37 is_stmt 0 view .LVU85
	movs	r3, #192	@ tmp177,
@ ../Core/Src/main.c:57701:   if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
	.loc 1 57701 7 view .LVU86
	add	r0, sp, #20	@ tmp192,,
@ ../Core/Src/main.c:57699:   PeriphClkInit.LptimClockSelection = RCC_LPTIM1CLKSOURCE_LSE;
	.loc 1 57699 37 view .LVU87
	lsls	r3, r3, #12	@ tmp177, tmp177,
	str	r3, [sp, #48]	@ tmp177, PeriphClkInit.LptimClockSelection
	.loc 1 57701 3 is_stmt 1 view .LVU88
@ ../Core/Src/main.c:57701:   if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
	.loc 1 57701 7 is_stmt 0 view .LVU89
	bl	HAL_RCCEx_PeriphCLKConfig		@
.LVL6:
@ ../Core/Src/main.c:57701:   if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
	.loc 1 57701 6 discriminator 1 view .LVU90
	cmp	r0, #0	@ tmp183,
	beq	.L1		@,
	.loc 1 57703 5 is_stmt 1 view .LVU91
.LBB22:
.LBI22:
	.loc 1 57720 6 view .LVU92
	.loc 1 57724 3 view .LVU93
.LBB23:
.LBI23:
	.loc 2 140 51 view .LVU94
.LBB24:
	.loc 2 142 3 view .LVU95
	.syntax divided
@ 142 "../Drivers/CMSIS/Include/cmsis_gcc.h" 1
	cpsid i	
@ 0 "" 2
	.thumb
	.syntax unified
.L7:
.LBE24:
.LBE23:
	.loc 1 57725 3 view .LVU96
	.loc 1 57727 3 view .LVU97
	.loc 1 57725 9 view .LVU98
	.loc 1 57725 3 view .LVU99
	.loc 1 57727 3 view .LVU100
	.loc 1 57725 9 view .LVU101
	b	.L7		@
.L1:
.LBE22:
@ ../Core/Src/main.c:57705: }
	.loc 1 57705 1 is_stmt 0 view .LVU102
	add	sp, sp, #112	@,,
	@ sp needed	@
	pop	{r4, pc}
.L10:
	.align	2
.L9:
	.word	1073770496
	.word	-6145
	.word	1073876992
	.cfi_endproc
.LFE48:
	.size	SystemClock_Config, .-SystemClock_Config
	.section	.text.startup.main,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.code	16
	.thumb_func
	.type	main, %function
main:
.LFB47:
	.loc 1 57578 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 57587 3 view .LVU104
@ ../Core/Src/main.c:57578: {
	.loc 1 57578 1 is_stmt 0 view .LVU105
	push	{r4, r5, r6, r7, lr}	@
	.cfi_def_cfa_offset 20
	.cfi_offset 4, -20
	.cfi_offset 5, -16
	.cfi_offset 6, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	mov	lr, fp	@,
	mov	r5, r8	@,
	mov	r7, r10	@,
	mov	r6, r9	@,
	push	{r5, r6, r7, lr}	@
	.cfi_def_cfa_offset 36
	.cfi_offset 8, -36
	.cfi_offset 9, -32
	.cfi_offset 10, -28
	.cfi_offset 11, -24
	sub	sp, sp, #12	@,,
	.cfi_def_cfa_offset 48
@ ../Core/Src/main.c:57587:   HAL_Init();
	.loc 1 57587 3 view .LVU106
	bl	HAL_Init		@
.LVL7:
	.loc 1 57594 3 is_stmt 1 view .LVU107
	bl	SystemClock_Config		@
.LVL8:
	.loc 1 57601 3 view .LVU108
	bl	MX_GPIO_Init		@
.LVL9:
	.loc 1 57602 3 view .LVU109
	bl	MX_LPTIM1_Init		@
.LVL10:
	.loc 1 57606 3 view .LVU110
	bl	HAL_SuspendTick		@
.LVL11:
	.loc 1 57609 3 view .LVU111
.LBB25:
	.loc 1 57609 7 view .LVU112
	.loc 1 57609 21 discriminator 1 view .LVU113
	movs	r3, #200	@ _5,
	lsls	r3, r3, #1	@ _5, _5,
	mov	r8, r3	@ _5, _5
	ldr	r3, .L19	@ tmp145,
	ldr	r4, .L19+4	@ ivtmp.30,
	mov	fp, r3	@ tmp145, tmp145
	ldr	r3, .L19+8	@ tmp146,
.LBE25:
@ ../Core/Src/main.c:57606:   HAL_SuspendTick();
	.loc 1 57606 3 is_stmt 0 view .LVU114
	movs	r5, r4	@ ivtmp.38, ivtmp.30
	mov	r10, r3	@ tmp146, tmp146
	ldr	r3, .L19+12	@ tmp147,
	add	r8, r8, r4	@ _5, ivtmp.30
	str	r3, [sp, #4]	@ tmp147, %sfp
.LBB26:
@ ../Core/Src/main.c:57611: 	  counter=0;
	.loc 1 57611 11 view .LVU115
	movs	r3, #0	@ tmp128,
	mov	r9, r3	@ tmp128, tmp128
.LVL12:
.L14:
	.loc 1 57611 4 is_stmt 1 view .LVU116
@ ../Core/Src/main.c:57611: 	  counter=0;
	.loc 1 57611 11 is_stmt 0 view .LVU117
	mov	r2, r9	@ tmp128, tmp128
	mov	r3, fp	@ tmp145, tmp145
	str	r2, [r3]	@ tmp128, counter
	.loc 1 57612 4 is_stmt 1 view .LVU118
@ ../Core/Src/main.c:57612: 	  done=0;
	.loc 1 57612 8 is_stmt 0 view .LVU119
	mov	r3, r10	@ tmp146, tmp146
@ ../Core/Src/main.c:57616: 	  HAL_LPTIM_Counter_Start_IT(&hlptim1, 32768 - 1);
	.loc 1 57616 4 view .LVU120
	ldr	r1, .L19+16	@,
	ldr	r0, [sp, #4]	@, %sfp
@ ../Core/Src/main.c:57612: 	  done=0;
	.loc 1 57612 8 view .LVU121
	strb	r2, [r3]	@ tmp128, done
	.loc 1 57616 4 is_stmt 1 view .LVU122
	bl	HAL_LPTIM_Counter_Start_IT		@
.LVL13:
	.loc 1 57619 4 view .LVU123
	.loc 1 57619 11 view .LVU124
	mov	r2, r10	@ tmp146, tmp146
@ ../Core/Src/main.c:57624: 	  measurements[i]=counter;
	.loc 1 57624 19 is_stmt 0 view .LVU125
	mov	r3, fp	@ tmp145, tmp145
@ ../Core/Src/main.c:57619: 	  while (!done /*&& counter<UINT32_MAX*/) {
	.loc 1 57619 11 view .LVU126
	ldrb	r2, [r2]	@ done, done
@ ../Core/Src/main.c:57624: 	  measurements[i]=counter;
	.loc 1 57624 19 view .LVU127
	ldr	r3, [r3]	@ pretmp_59, counter
@ ../Core/Src/main.c:57619: 	  while (!done /*&& counter<UINT32_MAX*/) {
	.loc 1 57619 11 view .LVU128
	cmp	r2, #0	@ done,
	bne	.L12		@,
.L13:
	.loc 1 57620 5 is_stmt 1 view .LVU129
	.loc 1 57619 11 view .LVU130
	.loc 1 57620 5 view .LVU131
	.loc 1 57619 11 view .LVU132
	b	.L13		@
.L12:
	.loc 1 57624 4 view .LVU133
@ ../Core/Src/main.c:57624: 	  measurements[i]=counter;
	.loc 1 57624 19 is_stmt 0 view .LVU134
	stmia	r5!, {r3}	@ MEM[(long unsigned int *)_35], pretmp_59
.LVL14:
	.loc 1 57609 28 is_stmt 1 discriminator 2 view .LVU135
	.loc 1 57609 21 discriminator 1 view .LVU136
	cmp	r8, r5	@ _5, ivtmp.38
	bne	.L14		@,
.LBE26:
	.loc 1 57628 3 view .LVU137
	bl	HAL_ResumeTick		@
.LVL15:
	.loc 1 57631 3 view .LVU138
.LBB27:
	.loc 1 57631 7 view .LVU139
	.loc 1 57631 21 discriminator 1 view .LVU140
	ldr	r3, .L19+20	@ tmp148,
	ldr	r0, [r3]	@ sum_lsm.22, sum
	ldr	r1, [r3, #4]	@ sum_lsm.22, sum
.LVL16:
.L15:
	.loc 1 57632 4 view .LVU141
@ ../Core/Src/main.c:57632: 	  sum+=measurements[i];
	.loc 1 57632 21 is_stmt 0 view .LVU142
	movs	r7, #0	@ _8,
	ldmia	r4!, {r6}	@ MEM[(long unsigned int *)_52], _8
.LVL17:
@ ../Core/Src/main.c:57632: 	  sum+=measurements[i];
	.loc 1 57632 7 view .LVU143
	adds	r0, r0, r6	@ sum_lsm.22, _8
	adcs	r1, r1, r7	@ sum_lsm.22, _8
	.loc 1 57631 28 is_stmt 1 discriminator 3 view .LVU144
.LVL18:
	.loc 1 57631 21 discriminator 1 view .LVU145
	cmp	r8, r4	@ _5, ivtmp.30
	bne	.L15		@,
	str	r0, [r3]	@ sum_lsm.22, sum
	str	r1, [r3, #4]	@ sum_lsm.22,
.LBE27:
	.loc 1 57634 3 view .LVU146
@ ../Core/Src/main.c:57634:   average=(double)sum/NO_OF_MEASUREMENTS;
	.loc 1 57634 11 is_stmt 0 view .LVU147
	bl	__aeabi_ul2d		@
.LVL19:
@ ../Core/Src/main.c:57634:   average=(double)sum/NO_OF_MEASUREMENTS;
	.loc 1 57634 22 view .LVU148
	movs	r2, #0	@,
	ldr	r3, .L19+24	@,
	bl	__aeabi_ddiv		@
.LVL20:
@ ../Core/Src/main.c:57634:   average=(double)sum/NO_OF_MEASUREMENTS;
	.loc 1 57634 10 view .LVU149
	ldr	r4, .L19+28	@ tmp142,
.LVL21:
	.loc 1 57634 10 view .LVU150
	str	r0, [r4]	@ tmp151, average
	str	r1, [r4, #4]	@ tmp151,
	.loc 1 57636 3 is_stmt 1 view .LVU151
	.syntax divided
@ 57636 "../Core/Src/main.c" 1
	NOP
@ 0 "" 2
	.thumb
	.syntax unified
.L16:
	.loc 1 57642 3 view .LVU152
	.loc 1 57646 3 view .LVU153
	.loc 1 57642 9 view .LVU154
	.loc 1 57642 3 view .LVU155
	.loc 1 57646 3 view .LVU156
	.loc 1 57642 9 view .LVU157
	b	.L16		@
.L20:
	.align	2
.L19:
	.word	counter
	.word	measurements
	.word	done
	.word	hlptim1
	.word	32767
	.word	sum
	.word	1079574528
	.word	average
	.cfi_endproc
.LFE47:
	.size	main, .-main
	.section	.text.HAL_LPTIM_AutoReloadMatchCallback,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	HAL_LPTIM_AutoReloadMatchCallback
	.syntax unified
	.code	16
	.thumb_func
	.type	HAL_LPTIM_AutoReloadMatchCallback, %function
HAL_LPTIM_AutoReloadMatchCallback:
.LVL22:
.LFB49:
	.loc 1 57709 69 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 57710 5 view .LVU159
@ ../Core/Src/main.c:57709: void HAL_LPTIM_AutoReloadMatchCallback(LPTIM_HandleTypeDef *hlptim) {
	.loc 1 57709 69 is_stmt 0 view .LVU160
	push	{r4, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
@ ../Core/Src/main.c:57710:     HAL_LPTIM_Counter_Stop_IT(&hlptim1);
	.loc 1 57710 5 view .LVU161
	ldr	r0, .L22	@ tmp115,
.LVL23:
	.loc 1 57710 5 view .LVU162
	bl	HAL_LPTIM_Counter_Stop_IT		@
.LVL24:
	.loc 1 57711 5 is_stmt 1 view .LVU163
@ ../Core/Src/main.c:57712: }
	.loc 1 57712 1 is_stmt 0 view .LVU164
	@ sp needed	@
@ ../Core/Src/main.c:57711:     done = 1;
	.loc 1 57711 10 view .LVU165
	movs	r2, #1	@ tmp117,
	ldr	r3, .L22+4	@ tmp116,
	strb	r2, [r3]	@ tmp117, done
@ ../Core/Src/main.c:57712: }
	.loc 1 57712 1 view .LVU166
	pop	{r4, pc}
.L23:
	.align	2
.L22:
	.word	hlptim1
	.word	done
	.cfi_endproc
.LFE49:
	.size	HAL_LPTIM_AutoReloadMatchCallback, .-HAL_LPTIM_AutoReloadMatchCallback
	.section	.text.Error_Handler,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	Error_Handler
	.syntax unified
	.code	16
	.thumb_func
	.type	Error_Handler, %function
Error_Handler:
.LFB50:
	.loc 1 57721 1 is_stmt 1 view -0
	.cfi_startproc
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 57724 3 view .LVU168
.LBB28:
.LBI28:
	.loc 2 140 51 view .LVU169
.LBB29:
	.loc 2 142 3 view .LVU170
	.syntax divided
@ 142 "../Drivers/CMSIS/Include/cmsis_gcc.h" 1
	cpsid i	
@ 0 "" 2
	.thumb
	.syntax unified
.L25:
.LBE29:
.LBE28:
	.loc 1 57725 3 view .LVU171
	.loc 1 57727 3 view .LVU172
	.loc 1 57725 9 view .LVU173
	.loc 1 57725 3 view .LVU174
	.loc 1 57727 3 view .LVU175
	.loc 1 57725 9 view .LVU176
	b	.L25		@
	.cfi_endproc
.LFE50:
	.size	Error_Handler, .-Error_Handler
	.global	average
	.section	.bss.average,"aw",%nobits
	.align	3
	.type	average, %object
	.size	average, 8
average:
	.space	8
	.global	sum
	.section	.bss.sum,"aw",%nobits
	.align	3
	.type	sum, %object
	.size	sum, 8
sum:
	.space	8
	.global	measurements
	.section	.bss.measurements,"aw",%nobits
	.align	3
	.type	measurements, %object
	.size	measurements, 400
measurements:
	.space	400
	.global	done
	.section	.bss.done,"aw",%nobits
	.type	done, %object
	.size	done, 1
done:
	.space	1
	.global	counter
	.section	.bss.counter,"aw",%nobits
	.align	2
	.type	counter, %object
	.size	counter, 4
counter:
	.space	4
	.text
