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
	.loc 1 152 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 112
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 153 3 view .LVU1
@ ../Core/Src/main.c:152: {
	.loc 1 152 1 is_stmt 0 view .LVU2
	push	{r4, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
	sub	sp, sp, #112	@,,
	.cfi_def_cfa_offset 120
@ ../Core/Src/main.c:153:   RCC_OscInitTypeDef RCC_OscInitStruct = {0};
	.loc 1 153 22 view .LVU3
	movs	r2, #56	@,
	movs	r1, #0	@,
	add	r0, sp, #56	@ tmp189,,
	bl	memset		@
.LVL0:
	.loc 1 154 3 is_stmt 1 view .LVU4
@ ../Core/Src/main.c:154:   RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};
	.loc 1 154 22 is_stmt 0 view .LVU5
	movs	r2, #20	@,
	movs	r1, #0	@,
	mov	r0, sp	@,
	bl	memset		@
.LVL1:
	.loc 1 155 3 is_stmt 1 view .LVU6
@ ../Core/Src/main.c:155:   RCC_PeriphCLKInitTypeDef PeriphClkInit = {0};
	.loc 1 155 28 is_stmt 0 view .LVU7
	movs	r2, #36	@,
	movs	r1, #0	@,
	add	r0, sp, #20	@ tmp190,,
	bl	memset		@
.LVL2:
	.loc 1 159 3 is_stmt 1 view .LVU8
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 153 is_stmt 0 view .LVU9
	movs	r3, #128	@ tmp140,
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 120 view .LVU10
	ldr	r1, .L9	@ tmp137,
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 128 view .LVU11
	ldr	r4, .L9+4	@ tmp139,
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 120 view .LVU12
	ldr	r2, [r1]	@ _1, MEM[(struct PWR_TypeDef *)1073770496B].CR
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 153 view .LVU13
	lsls	r3, r3, #4	@ tmp140, tmp140,
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 128 view .LVU14
	ands	r2, r4	@ _2, tmp139
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 153 view .LVU15
	orrs	r3, r2	@ _3, _2
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 63 view .LVU16
	str	r3, [r1]	@ _3, MEM[(struct PWR_TypeDef *)1073770496B].CR
	.loc 1 163 3 is_stmt 1 view .LVU17
	bl	HAL_PWR_EnableBkUpAccess		@
.LVL3:
	.loc 1 164 3 view .LVU18
@ ../Core/Src/main.c:164:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 164 155 is_stmt 0 view .LVU19
	ldr	r2, .L9+8	@ tmp142,
@ ../Core/Src/main.c:177:   if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
	.loc 1 177 7 view .LVU20
	add	r0, sp, #56	@ tmp191,,
@ ../Core/Src/main.c:164:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 164 155 view .LVU21
	ldr	r3, [r2, #80]	@ _4, MEM[(struct RCC_TypeDef *)1073876992B].CSR
@ ../Core/Src/main.c:164:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 164 189 view .LVU22
	ands	r3, r4	@ _5, tmp139
@ ../Core/Src/main.c:164:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 164 81 view .LVU23
	str	r3, [r2, #80]	@ _5, MEM[(struct RCC_TypeDef *)1073876992B].CSR
	.loc 1 169 3 is_stmt 1 view .LVU24
@ ../Core/Src/main.c:169:   RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI|RCC_OSCILLATORTYPE_LSE;
	.loc 1 169 36 is_stmt 0 view .LVU25
	movs	r3, #6	@ tmp146,
@ ../Core/Src/main.c:170:   RCC_OscInitStruct.LSEState = RCC_LSE_ON;
	.loc 1 170 30 view .LVU26
	movs	r2, #128	@ tmp147,
@ ../Core/Src/main.c:169:   RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI|RCC_OSCILLATORTYPE_LSE;
	.loc 1 169 36 view .LVU27
	str	r3, [sp, #56]	@ tmp146, RCC_OscInitStruct.OscillatorType
	.loc 1 170 3 is_stmt 1 view .LVU28
	.loc 1 171 3 view .LVU29
@ ../Core/Src/main.c:170:   RCC_OscInitStruct.LSEState = RCC_LSE_ON;
	.loc 1 170 30 is_stmt 0 view .LVU30
	movs	r3, #1	@,
	lsls	r2, r2, #1	@ tmp147, tmp147,
	str	r2, [sp, #64]	@ tmp147, MEM <vector(2) long unsigned int> [(long unsigned int *)&RCC_OscInitStruct + 8B]
	str	r3, [sp, #68]	@ tmp147,
	.loc 1 172 3 is_stmt 1 view .LVU31
@ ../Core/Src/main.c:172:   RCC_OscInitStruct.HSICalibrationValue = RCC_HSICALIBRATION_DEFAULT;
	.loc 1 172 41 is_stmt 0 view .LVU32
	movs	r3, #16	@ tmp149,
	str	r3, [sp, #72]	@ tmp149, RCC_OscInitStruct.HSICalibrationValue
	.loc 1 173 3 is_stmt 1 view .LVU33
@ ../Core/Src/main.c:173:   RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
	.loc 1 173 34 is_stmt 0 view .LVU34
	subs	r3, r3, #14	@ tmp151,
	str	r3, [sp, #96]	@ tmp151, RCC_OscInitStruct.PLL.PLLState
	.loc 1 174 3 is_stmt 1 view .LVU35
@ ../Core/Src/main.c:174:   RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSI;
	.loc 1 174 35 is_stmt 0 view .LVU36
	movs	r3, #0	@ tmp153,
	str	r3, [sp, #100]	@ tmp153, RCC_OscInitStruct.PLL.PLLSource
	.loc 1 175 3 is_stmt 1 view .LVU37
@ ../Core/Src/main.c:175:   RCC_OscInitStruct.PLL.PLLMUL = RCC_PLLMUL_4;
	.loc 1 175 32 is_stmt 0 view .LVU38
	movs	r3, #128	@ tmp155,
	lsls	r3, r3, #11	@ tmp155, tmp155,
	str	r3, [sp, #104]	@ tmp155, RCC_OscInitStruct.PLL.PLLMUL
	.loc 1 176 3 is_stmt 1 view .LVU39
@ ../Core/Src/main.c:176:   RCC_OscInitStruct.PLL.PLLDIV = RCC_PLLDIV_2;
	.loc 1 176 32 is_stmt 0 view .LVU40
	movs	r3, #128	@ tmp157,
	lsls	r3, r3, #15	@ tmp157, tmp157,
	str	r3, [sp, #108]	@ tmp157, RCC_OscInitStruct.PLL.PLLDIV
	.loc 1 177 3 is_stmt 1 view .LVU41
@ ../Core/Src/main.c:177:   if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
	.loc 1 177 7 is_stmt 0 view .LVU42
	bl	HAL_RCC_OscConfig		@
.LVL4:
@ ../Core/Src/main.c:177:   if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
	.loc 1 177 6 discriminator 1 view .LVU43
	cmp	r0, #0	@ tmp159,
	beq	.L2		@,
	.loc 1 179 5 is_stmt 1 view .LVU44
.LBB16:
.LBI16:
	.loc 1 217 6 view .LVU45
	.loc 1 221 3 view .LVU46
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
	.loc 1 222 3 view .LVU49
	.loc 1 224 3 view .LVU50
	.loc 1 222 9 view .LVU51
	.loc 1 222 3 view .LVU52
	.loc 1 224 3 view .LVU53
	.loc 1 222 9 view .LVU54
	b	.L3		@
.L2:
.LBE16:
	.loc 1 184 3 view .LVU55
@ ../Core/Src/main.c:184:   RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
	.loc 1 184 31 is_stmt 0 view .LVU56
	movs	r3, #15	@ tmp162,
@ ../Core/Src/main.c:187:   RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
	.loc 1 187 35 view .LVU57
	str	r0, [sp, #8]	@ tmp159, RCC_ClkInitStruct.AHBCLKDivider
@ ../Core/Src/main.c:184:   RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
	.loc 1 184 31 view .LVU58
	str	r3, [sp]	@ tmp162, RCC_ClkInitStruct.ClockType
	.loc 1 186 3 is_stmt 1 view .LVU59
@ ../Core/Src/main.c:188:   RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV1;
	.loc 1 188 36 is_stmt 0 view .LVU60
	str	r0, [sp, #12]	@ tmp159, RCC_ClkInitStruct.APB1CLKDivider
@ ../Core/Src/main.c:186:   RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
	.loc 1 186 34 view .LVU61
	subs	r3, r3, #12	@ tmp164,
@ ../Core/Src/main.c:189:   RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;
	.loc 1 189 36 view .LVU62
	str	r0, [sp, #16]	@ tmp159, RCC_ClkInitStruct.APB2CLKDivider
@ ../Core/Src/main.c:191:   if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_1) != HAL_OK)
	.loc 1 191 7 view .LVU63
	movs	r1, #1	@,
	mov	r0, sp	@,
@ ../Core/Src/main.c:186:   RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
	.loc 1 186 34 view .LVU64
	str	r3, [sp, #4]	@ tmp164, RCC_ClkInitStruct.SYSCLKSource
	.loc 1 187 3 is_stmt 1 view .LVU65
	.loc 1 188 3 view .LVU66
	.loc 1 189 3 view .LVU67
	.loc 1 191 3 view .LVU68
@ ../Core/Src/main.c:191:   if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_1) != HAL_OK)
	.loc 1 191 7 is_stmt 0 view .LVU69
	bl	HAL_RCC_ClockConfig		@
.LVL5:
@ ../Core/Src/main.c:191:   if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_1) != HAL_OK)
	.loc 1 191 6 discriminator 1 view .LVU70
	cmp	r0, #0	@ tmp182,
	beq	.L4		@,
	.loc 1 193 5 is_stmt 1 view .LVU71
.LBB19:
.LBI19:
	.loc 1 217 6 view .LVU72
	.loc 1 221 3 view .LVU73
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
	.loc 1 222 3 view .LVU76
	.loc 1 224 3 view .LVU77
	.loc 1 222 9 view .LVU78
	.loc 1 222 3 view .LVU79
	.loc 1 224 3 view .LVU80
	.loc 1 222 9 view .LVU81
	b	.L5		@
.L4:
.LBE19:
	.loc 1 195 3 view .LVU82
@ ../Core/Src/main.c:195:   PeriphClkInit.PeriphClockSelection = RCC_PERIPHCLK_LPTIM1;
	.loc 1 195 38 is_stmt 0 view .LVU83
	movs	r3, #128	@ tmp175,
	str	r3, [sp, #20]	@ tmp175, PeriphClkInit.PeriphClockSelection
	.loc 1 196 3 is_stmt 1 view .LVU84
@ ../Core/Src/main.c:196:   PeriphClkInit.LptimClockSelection = RCC_LPTIM1CLKSOURCE_LSE;
	.loc 1 196 37 is_stmt 0 view .LVU85
	movs	r3, #192	@ tmp177,
@ ../Core/Src/main.c:198:   if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
	.loc 1 198 7 view .LVU86
	add	r0, sp, #20	@ tmp192,,
@ ../Core/Src/main.c:196:   PeriphClkInit.LptimClockSelection = RCC_LPTIM1CLKSOURCE_LSE;
	.loc 1 196 37 view .LVU87
	lsls	r3, r3, #12	@ tmp177, tmp177,
	str	r3, [sp, #48]	@ tmp177, PeriphClkInit.LptimClockSelection
	.loc 1 198 3 is_stmt 1 view .LVU88
@ ../Core/Src/main.c:198:   if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
	.loc 1 198 7 is_stmt 0 view .LVU89
	bl	HAL_RCCEx_PeriphCLKConfig		@
.LVL6:
@ ../Core/Src/main.c:198:   if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
	.loc 1 198 6 discriminator 1 view .LVU90
	cmp	r0, #0	@ tmp183,
	beq	.L1		@,
	.loc 1 200 5 is_stmt 1 view .LVU91
.LBB22:
.LBI22:
	.loc 1 217 6 view .LVU92
	.loc 1 221 3 view .LVU93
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
	.loc 1 222 3 view .LVU96
	.loc 1 224 3 view .LVU97
	.loc 1 222 9 view .LVU98
	.loc 1 222 3 view .LVU99
	.loc 1 224 3 view .LVU100
	.loc 1 222 9 view .LVU101
	b	.L7		@
.L1:
.LBE22:
@ ../Core/Src/main.c:202: }
	.loc 1 202 1 is_stmt 0 view .LVU102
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
	.loc 1 75 1 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 84 3 view .LVU104
@ ../Core/Src/main.c:75: {
	.loc 1 75 1 is_stmt 0 view .LVU105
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
@ ../Core/Src/main.c:84:   HAL_Init();
	.loc 1 84 3 view .LVU106
	bl	HAL_Init		@
.LVL7:
	.loc 1 91 3 is_stmt 1 view .LVU107
	bl	SystemClock_Config		@
.LVL8:
	.loc 1 98 3 view .LVU108
	bl	MX_GPIO_Init		@
.LVL9:
	.loc 1 99 3 view .LVU109
	bl	MX_LPTIM1_Init		@
.LVL10:
	.loc 1 103 3 view .LVU110
	bl	HAL_SuspendTick		@
.LVL11:
	.loc 1 106 3 view .LVU111
.LBB25:
	.loc 1 106 7 view .LVU112
	.loc 1 106 21 discriminator 1 view .LVU113
	movs	r3, #200	@ _9,
	lsls	r3, r3, #1	@ _9, _9,
	mov	r10, r3	@ _9, _9
	ldr	r3, .L21	@ tmp152,
	ldr	r5, .L21+4	@ ivtmp.30,
	mov	r9, r3	@ tmp152, tmp152
	ldr	r3, .L21+8	@ tmp154,
.LBE25:
@ ../Core/Src/main.c:103:   HAL_SuspendTick();
	.loc 1 103 3 is_stmt 0 view .LVU114
	mov	r8, r5	@ ivtmp.41, ivtmp.30
	str	r3, [sp, #4]	@ tmp154, %sfp
.LBB26:
@ ../Core/Src/main.c:108: 	  counter=0;
	.loc 1 108 11 view .LVU115
	movs	r3, #0	@ tmp130,
	mov	fp, r3	@ tmp130, tmp130
	ldr	r4, .L21+12	@ tmp153,
	add	r10, r10, r5	@ _9, ivtmp.30
.LVL12:
.L14:
	.loc 1 108 4 is_stmt 1 view .LVU116
@ ../Core/Src/main.c:108: 	  counter=0;
	.loc 1 108 11 is_stmt 0 view .LVU117
	mov	r2, fp	@ tmp130, tmp130
	mov	r3, r9	@ tmp152, tmp152
@ ../Core/Src/main.c:113: 	  HAL_LPTIM_Counter_Start_IT(&hlptim1, 32768 - 1);
	.loc 1 113 4 view .LVU118
	ldr	r1, .L21+16	@,
	ldr	r0, [sp, #4]	@, %sfp
@ ../Core/Src/main.c:108: 	  counter=0;
	.loc 1 108 11 view .LVU119
	str	r2, [r3]	@ tmp130, counter
	.loc 1 109 4 is_stmt 1 view .LVU120
@ ../Core/Src/main.c:109: 	  done=0;
	.loc 1 109 8 is_stmt 0 view .LVU121
	strb	r2, [r4]	@ tmp130, done
	.loc 1 113 4 is_stmt 1 view .LVU122
	bl	HAL_LPTIM_Counter_Start_IT		@
.LVL13:
	.loc 1 116 4 view .LVU123
	.loc 1 116 11 view .LVU124
	mov	r3, r9	@ tmp152, tmp152
	ldrb	r2, [r4]	@ done, done
	ldr	r3, [r3]	@ ivtmp.33, counter
	cmp	r2, #0	@ done,
	bne	.L12		@,
	adds	r2, r3, #1	@ ivtmp.33, ivtmp.33,
.L13:
	.loc 1 117 5 view .LVU125
	.loc 1 116 11 view .LVU126
	ldrb	r1, [r4]	@ done, done
	movs	r3, r2	@ ivtmp.33, ivtmp.33
	adds	r2, r2, #1	@ ivtmp.33,
	cmp	r1, #0	@ done,
	beq	.L13		@,
	mov	r2, r9	@ tmp152, tmp152
	str	r3, [r2]	@ ivtmp.33, counter
.L12:
	.loc 1 121 4 view .LVU127
@ ../Core/Src/main.c:121: 	  measurements[i]=counter;
	.loc 1 121 19 is_stmt 0 view .LVU128
	mov	r2, r8	@ ivtmp.41, ivtmp.41
	stmia	r2!, {r3}	@ MEM[(long unsigned int *)_36], ivtmp.33
	mov	r8, r2	@ ivtmp.41, ivtmp.41
.LVL14:
	.loc 1 106 28 is_stmt 1 discriminator 2 view .LVU129
	.loc 1 106 21 discriminator 1 view .LVU130
	cmp	r2, r10	@ ivtmp.41, _9
	bne	.L14		@,
.LBE26:
	.loc 1 125 3 view .LVU131
	bl	HAL_ResumeTick		@
.LVL15:
	.loc 1 128 3 view .LVU132
.LBB27:
	.loc 1 128 7 view .LVU133
	.loc 1 128 21 discriminator 1 view .LVU134
	ldr	r3, .L21+20	@ tmp155,
	ldr	r0, [r3]	@ sum_lsm.21, sum
	ldr	r1, [r3, #4]	@ sum_lsm.21, sum
.LVL16:
.L15:
	.loc 1 129 4 view .LVU135
@ ../Core/Src/main.c:129: 	  sum+=measurements[i];
	.loc 1 129 21 is_stmt 0 view .LVU136
	movs	r7, #0	@ _8,
	ldmia	r5!, {r6}	@ MEM[(long unsigned int *)_53], _8
.LVL17:
@ ../Core/Src/main.c:129: 	  sum+=measurements[i];
	.loc 1 129 7 view .LVU137
	adds	r0, r0, r6	@ sum_lsm.21, _8
	adcs	r1, r1, r7	@ sum_lsm.21, _8
	.loc 1 128 28 is_stmt 1 discriminator 3 view .LVU138
.LVL18:
	.loc 1 128 21 discriminator 1 view .LVU139
	cmp	r10, r5	@ _9, ivtmp.30
	bne	.L15		@,
	str	r0, [r3]	@ sum_lsm.21, sum
	str	r1, [r3, #4]	@ sum_lsm.21,
.LBE27:
	.loc 1 131 3 view .LVU140
@ ../Core/Src/main.c:131:   average=(double)sum/NO_OF_MEASUREMENTS;
	.loc 1 131 11 is_stmt 0 view .LVU141
	bl	__aeabi_ul2d		@
.LVL19:
@ ../Core/Src/main.c:131:   average=(double)sum/NO_OF_MEASUREMENTS;
	.loc 1 131 22 view .LVU142
	movs	r2, #0	@,
	ldr	r3, .L21+24	@,
	bl	__aeabi_ddiv		@
.LVL20:
@ ../Core/Src/main.c:131:   average=(double)sum/NO_OF_MEASUREMENTS;
	.loc 1 131 10 view .LVU143
	ldr	r4, .L21+28	@ tmp149,
	str	r0, [r4]	@ tmp158, average
	str	r1, [r4, #4]	@ tmp158,
	.loc 1 133 3 is_stmt 1 view .LVU144
	.syntax divided
@ 133 "../Core/Src/main.c" 1
	NOP
@ 0 "" 2
	.thumb
	.syntax unified
.L16:
	.loc 1 139 3 view .LVU145
	.loc 1 143 3 view .LVU146
	.loc 1 139 9 view .LVU147
	.loc 1 139 3 view .LVU148
	.loc 1 143 3 view .LVU149
	.loc 1 139 9 view .LVU150
	b	.L16		@
.L22:
	.align	2
.L21:
	.word	counter
	.word	measurements
	.word	hlptim1
	.word	done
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
.LVL21:
.LFB49:
	.loc 1 206 69 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 207 5 view .LVU152
@ ../Core/Src/main.c:206: void HAL_LPTIM_AutoReloadMatchCallback(LPTIM_HandleTypeDef *hlptim) {
	.loc 1 206 69 is_stmt 0 view .LVU153
	push	{r4, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
@ ../Core/Src/main.c:207:     HAL_LPTIM_Counter_Stop_IT(&hlptim1);
	.loc 1 207 5 view .LVU154
	ldr	r0, .L24	@ tmp115,
.LVL22:
	.loc 1 207 5 view .LVU155
	bl	HAL_LPTIM_Counter_Stop_IT		@
.LVL23:
	.loc 1 208 5 is_stmt 1 view .LVU156
@ ../Core/Src/main.c:209: }
	.loc 1 209 1 is_stmt 0 view .LVU157
	@ sp needed	@
@ ../Core/Src/main.c:208:     done = 1;
	.loc 1 208 10 view .LVU158
	movs	r2, #1	@ tmp117,
	ldr	r3, .L24+4	@ tmp116,
	strb	r2, [r3]	@ tmp117, done
@ ../Core/Src/main.c:209: }
	.loc 1 209 1 view .LVU159
	pop	{r4, pc}
.L25:
	.align	2
.L24:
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
	.loc 1 218 1 is_stmt 1 view -0
	.cfi_startproc
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.loc 1 221 3 view .LVU161
.LBB28:
.LBI28:
	.loc 2 140 51 view .LVU162
.LBB29:
	.loc 2 142 3 view .LVU163
	.syntax divided
@ 142 "../Drivers/CMSIS/Include/cmsis_gcc.h" 1
	cpsid i	
@ 0 "" 2
	.thumb
	.syntax unified
.L27:
.LBE29:
.LBE28:
	.loc 1 222 3 view .LVU164
	.loc 1 224 3 view .LVU165
	.loc 1 222 9 view .LVU166
	.loc 1 222 3 view .LVU167
	.loc 1 224 3 view .LVU168
	.loc 1 222 9 view .LVU169
	b	.L27		@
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
