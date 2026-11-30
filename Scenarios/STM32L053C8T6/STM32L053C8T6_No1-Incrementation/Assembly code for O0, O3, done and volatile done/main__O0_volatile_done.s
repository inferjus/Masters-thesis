	.cpu cortex-m0plus
	.arch armv6s-m
	.fpu softvfp
	.eabi_attribute 20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute 21, 1	@ Tag_ABI_FP_exceptions
	.eabi_attribute 23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute 24, 1	@ Tag_ABI_align8_needed
	.eabi_attribute 25, 1	@ Tag_ABI_align8_preserved
	.eabi_attribute 26, 1	@ Tag_ABI_enum_size
	.eabi_attribute 30, 6	@ Tag_ABI_optimization_goals
	.eabi_attribute 34, 0	@ Tag_CPU_unaligned_access
	.eabi_attribute 18, 4	@ Tag_ABI_PCS_wchar_t
	.file	"main.c"
@ GNU C11 (GNU Tools for STM32 14.3.rel1.20251027-0700) version 14.3.1 20250623 (arm-none-eabi)
@	compiled by GNU C version 7.3-win32 20180312, GMP version 6.2.1, MPFR version 3.1.6, MPC version 1.0.3, isl version isl-0.15-1-g835ea3a-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mcpu=cortex-m0plus -mfloat-abi=soft -mthumb -march=armv6s-m -g3 -O0 -std=gnu11 -ffunction-sections -fdata-sections -fstack-usage -fcyclomatic-complexity -ftls-model=local-exec
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "../Core/Src/main.c"
	.global	counter
	.section	.bss.counter,"aw",%nobits
	.align	2
	.type	counter, %object
	.size	counter, 4
counter:
	.space	4
	.global	done
	.section	.bss.done,"aw",%nobits
	.type	done, %object
	.size	done, 1
done:
	.space	1
	.global	measurements
	.section	.bss.measurements,"aw",%nobits
	.align	2
	.type	measurements, %object
	.size	measurements, 400
measurements:
	.space	400
	.global	sum
	.section	.bss.sum,"aw",%nobits
	.align	3
	.type	sum, %object
	.size	sum, 8
sum:
	.space	8
	.global	average
	.section	.bss.average,"aw",%nobits
	.align	3
	.type	average, %object
	.size	average, 8
average:
	.space	8
	.section	.text.main,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.code	16
	.thumb_func
	.type	main, %function
main:
.LFB47:
	.loc 1 75 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r7, lr}	@
	.cfi_def_cfa_offset 16
	.cfi_offset 4, -16
	.cfi_offset 5, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #8	@,,
	.cfi_def_cfa_offset 24
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ ../Core/Src/main.c:84:   HAL_Init();
	.loc 1 84 3
	bl	HAL_Init		@
@ ../Core/Src/main.c:91:   SystemClock_Config();
	.loc 1 91 3
	bl	SystemClock_Config		@
@ ../Core/Src/main.c:98:   MX_GPIO_Init();
	.loc 1 98 3
	bl	MX_GPIO_Init		@
@ ../Core/Src/main.c:99:   MX_LPTIM1_Init();
	.loc 1 99 3
	bl	MX_LPTIM1_Init		@
@ ../Core/Src/main.c:103:   HAL_SuspendTick();
	.loc 1 103 3
	bl	HAL_SuspendTick		@
.LBB4:
@ ../Core/Src/main.c:106:   for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
	.loc 1 106 15
	adds	r3, r7, #7	@ tmp130,,
	movs	r2, #0	@ tmp131,
	strb	r2, [r3]	@ tmp132, i
@ ../Core/Src/main.c:106:   for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
	.loc 1 106 3
	b	.L2		@
.L5:
@ ../Core/Src/main.c:108: 	  counter=0;
	.loc 1 108 11
	ldr	r3, .L9	@ tmp133,
	movs	r2, #0	@ tmp134,
	str	r2, [r3]	@ tmp134, counter
@ ../Core/Src/main.c:109: 	  done=0;
	.loc 1 109 8
	ldr	r3, .L9+4	@ tmp135,
	movs	r2, #0	@ tmp136,
	strb	r2, [r3]	@ tmp137, done
@ ../Core/Src/main.c:113: 	  HAL_LPTIM_Counter_Start_IT(&hlptim1, 32768 - 1);
	.loc 1 113 4
	ldr	r2, .L9+8	@ tmp138,
	ldr	r3, .L9+12	@ tmp139,
	movs	r1, r2	@, tmp138
	movs	r0, r3	@, tmp139
	bl	HAL_LPTIM_Counter_Start_IT		@
@ ../Core/Src/main.c:116: 	  while (!done /*&& counter<UINT32_MAX*/) {
	.loc 1 116 10
	b	.L3		@
.L4:
@ ../Core/Src/main.c:117: 		  counter++;
	.loc 1 117 12
	ldr	r3, .L9	@ tmp140,
	ldr	r3, [r3]	@ counter.0_1, counter
	adds	r2, r3, #1	@ _2, counter.0_1,
	ldr	r3, .L9	@ tmp141,
	str	r2, [r3]	@ _2, counter
.L3:
@ ../Core/Src/main.c:116: 	  while (!done /*&& counter<UINT32_MAX*/) {
	.loc 1 116 11
	ldr	r3, .L9+4	@ tmp142,
	ldrb	r3, [r3]	@ tmp143, done
	uxtb	r3, r3	@ done.1_3, tmp143
	cmp	r3, #0	@ done.1_3,
	beq	.L4		@,
@ ../Core/Src/main.c:121: 	  measurements[i]=counter;
	.loc 1 121 16
	adds	r3, r7, #7	@ tmp144,,
	ldrb	r2, [r3]	@ _4, i
@ ../Core/Src/main.c:121: 	  measurements[i]=counter;
	.loc 1 121 19
	ldr	r3, .L9	@ tmp145,
	ldr	r1, [r3]	@ counter.2_5, counter
	ldr	r3, .L9+16	@ tmp146,
	lsls	r2, r2, #2	@ tmp147, _4,
	str	r1, [r2, r3]	@ counter.2_5, measurements[_4]
@ ../Core/Src/main.c:106:   for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
	.loc 1 106 28 discriminator 2
	adds	r3, r7, #7	@ tmp148,,
	ldrb	r2, [r3]	@ i.3_6, i
	adds	r3, r7, #7	@ tmp149,,
	adds	r2, r2, #1	@ tmp150,
	strb	r2, [r3]	@ tmp151, i
.L2:
@ ../Core/Src/main.c:106:   for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
	.loc 1 106 21 discriminator 1
	adds	r3, r7, #7	@ tmp152,,
	ldrb	r3, [r3]	@ tmp155, i
	cmp	r3, #99	@ tmp155,
	bls	.L5		@,
.LBE4:
@ ../Core/Src/main.c:125:   HAL_ResumeTick();
	.loc 1 125 3
	bl	HAL_ResumeTick		@
.LBB5:
@ ../Core/Src/main.c:128:   for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
	.loc 1 128 15
	adds	r3, r7, #6	@ tmp156,,
	movs	r2, #0	@ tmp157,
	strb	r2, [r3]	@ tmp158, i
@ ../Core/Src/main.c:128:   for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
	.loc 1 128 3
	b	.L6		@
.L7:
@ ../Core/Src/main.c:129: 	  sum+=measurements[i];
	.loc 1 129 21
	adds	r3, r7, #6	@ tmp159,,
	ldrb	r2, [r3]	@ _7, i
	ldr	r3, .L9+16	@ tmp160,
	lsls	r2, r2, #2	@ tmp161, _7,
	ldr	r3, [r2, r3]	@ _8, measurements[_7]
	movs	r4, r3	@ _9, _8
	movs	r3, #0	@ tmp162,
	movs	r5, r3	@ _9, tmp162
@ ../Core/Src/main.c:129: 	  sum+=measurements[i];
	.loc 1 129 7
	ldr	r3, .L9+20	@ tmp163,
	ldr	r2, [r3]	@ sum.4_10, sum
	ldr	r3, [r3, #4]	@ sum.4_10, sum
	adds	r2, r2, r4	@ _11, _9
	adcs	r3, r3, r5	@ _11, _9
	ldr	r1, .L9+20	@ tmp164,
	str	r2, [r1]	@ _11, sum
	str	r3, [r1, #4]	@ _11,
@ ../Core/Src/main.c:128:   for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
	.loc 1 128 28 discriminator 3
	adds	r3, r7, #6	@ tmp165,,
	ldrb	r2, [r3]	@ i.5_12, i
	adds	r3, r7, #6	@ tmp166,,
	adds	r2, r2, #1	@ tmp167,
	strb	r2, [r3]	@ tmp168, i
.L6:
@ ../Core/Src/main.c:128:   for(uint8_t i=0; i<NO_OF_MEASUREMENTS; i++) {
	.loc 1 128 21 discriminator 1
	adds	r3, r7, #6	@ tmp169,,
	ldrb	r3, [r3]	@ tmp172, i
	cmp	r3, #99	@ tmp172,
	bls	.L7		@,
.LBE5:
@ ../Core/Src/main.c:131:   average=(double)sum/NO_OF_MEASUREMENTS;
	.loc 1 131 11
	ldr	r3, .L9+20	@ tmp173,
	ldr	r2, [r3]	@ sum.6_13, sum
	ldr	r3, [r3, #4]	@ sum.6_13, sum
	movs	r0, r2	@, sum.6_13
	movs	r1, r3	@, sum.6_13
	bl	__aeabi_ul2d		@
@ ../Core/Src/main.c:131:   average=(double)sum/NO_OF_MEASUREMENTS;
	.loc 1 131 22
	movs	r2, #0	@,
	ldr	r3, .L9+24	@,
	bl	__aeabi_ddiv		@
	movs	r2, r0	@ _15,
	movs	r3, r1	@ _15,
@ ../Core/Src/main.c:131:   average=(double)sum/NO_OF_MEASUREMENTS;
	.loc 1 131 10
	ldr	r1, .L9+28	@ tmp175,
	str	r2, [r1]	@ _15, average
	str	r3, [r1, #4]	@ _15,
@ ../Core/Src/main.c:133:   asm("NOP");
	.loc 1 133 3
	.syntax divided
@ 133 "../Core/Src/main.c" 1
	NOP
@ 0 "" 2
	.thumb
	.syntax unified
.L8:
@ ../Core/Src/main.c:139:   while (1) {
	.loc 1 139 9
	nop
	b	.L8		@
.L10:
	.align	2
.L9:
	.word	counter
	.word	done
	.word	32767
	.word	hlptim1
	.word	measurements
	.word	sum
	.word	1079574528
	.word	average
	.cfi_endproc
.LFE47:
	.size	main, .-main
	.section	.text.SystemClock_Config,"ax",%progbits
	.align	1
	.global	SystemClock_Config
	.syntax unified
	.code	16
	.thumb_func
	.type	SystemClock_Config, %function
SystemClock_Config:
.LFB48:
	.loc 1 152 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 112
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r7, lr}	@
	.cfi_def_cfa_offset 12
	.cfi_offset 4, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #116	@,,
	.cfi_def_cfa_offset 128
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ ../Core/Src/main.c:153:   RCC_OscInitTypeDef RCC_OscInitStruct = {0};
	.loc 1 153 22
	movs	r4, #56	@ tmp189,
	adds	r3, r7, r4	@ tmp126,, tmp189
	movs	r0, r3	@ tmp127, tmp126
	movs	r3, #56	@ tmp128,
	movs	r2, r3	@, tmp128
	movs	r1, #0	@,
	bl	memset		@
@ ../Core/Src/main.c:154:   RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};
	.loc 1 154 22
	movs	r3, #36	@ tmp190,
	adds	r3, r7, r3	@ tmp131,, tmp190
	movs	r0, r3	@ tmp132, tmp131
	movs	r3, #20	@ tmp133,
	movs	r2, r3	@, tmp133
	movs	r1, #0	@,
	bl	memset		@
@ ../Core/Src/main.c:155:   RCC_PeriphCLKInitTypeDef PeriphClkInit = {0};
	.loc 1 155 28
	movs	r3, r7	@ tmp136,
	movs	r0, r3	@ tmp137, tmp136
	movs	r3, #36	@ tmp138,
	movs	r2, r3	@, tmp138
	movs	r1, #0	@,
	bl	memset		@
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 120
	ldr	r3, .L16	@ _1,
	ldr	r3, [r3]	@ _2, _1->CR
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 128
	ldr	r2, .L16+4	@ tmp141,
	ands	r2, r3	@ _3, _2
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 56
	ldr	r3, .L16	@ _4,
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 153
	movs	r1, #128	@ tmp184,
	lsls	r1, r1, #4	@ tmp142, tmp184,
	orrs	r2, r1	@ _5, tmp142
@ ../Core/Src/main.c:159:   __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
	.loc 1 159 63
	str	r2, [r3]	@ _5, _4->CR
@ ../Core/Src/main.c:163:   HAL_PWR_EnableBkUpAccess();
	.loc 1 163 3
	bl	HAL_PWR_EnableBkUpAccess		@
@ ../Core/Src/main.c:164:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 164 155
	ldr	r3, .L16+8	@ _6,
	ldr	r2, [r3, #80]	@ _7, _6->CSR
@ ../Core/Src/main.c:164:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 164 73
	ldr	r3, .L16+8	@ _8,
@ ../Core/Src/main.c:164:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 164 189
	ldr	r1, .L16+4	@ tmp143,
	ands	r2, r1	@ _9, tmp143
@ ../Core/Src/main.c:164:   __HAL_RCC_LSEDRIVE_CONFIG(RCC_LSEDRIVE_LOW);
	.loc 1 164 81
	str	r2, [r3, #80]	@ _9, _8->CSR
@ ../Core/Src/main.c:169:   RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI|RCC_OSCILLATORTYPE_LSE;
	.loc 1 169 36
	adds	r3, r7, r4	@ tmp144,, tmp191
	movs	r2, #6	@ tmp145,
	str	r2, [r3]	@ tmp145, RCC_OscInitStruct.OscillatorType
@ ../Core/Src/main.c:170:   RCC_OscInitStruct.LSEState = RCC_LSE_ON;
	.loc 1 170 30
	adds	r3, r7, r4	@ tmp146,, tmp192
	movs	r2, #128	@ tmp185,
	lsls	r2, r2, #1	@ tmp147, tmp185,
	str	r2, [r3, #8]	@ tmp147, RCC_OscInitStruct.LSEState
@ ../Core/Src/main.c:171:   RCC_OscInitStruct.HSIState = RCC_HSI_ON;
	.loc 1 171 30
	movs	r1, r4	@ tmp193, tmp192
	adds	r3, r7, r1	@ tmp148,, tmp193
	movs	r2, #1	@ tmp149,
	str	r2, [r3, #12]	@ tmp149, RCC_OscInitStruct.HSIState
@ ../Core/Src/main.c:172:   RCC_OscInitStruct.HSICalibrationValue = RCC_HSICALIBRATION_DEFAULT;
	.loc 1 172 41
	adds	r3, r7, r1	@ tmp150,, tmp194
	movs	r2, #16	@ tmp151,
	str	r2, [r3, #16]	@ tmp151, RCC_OscInitStruct.HSICalibrationValue
@ ../Core/Src/main.c:173:   RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
	.loc 1 173 34
	adds	r3, r7, r1	@ tmp152,, tmp195
	movs	r2, #2	@ tmp153,
	str	r2, [r3, #40]	@ tmp153, RCC_OscInitStruct.PLL.PLLState
@ ../Core/Src/main.c:174:   RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSI;
	.loc 1 174 35
	adds	r3, r7, r1	@ tmp154,, tmp196
	movs	r2, #0	@ tmp155,
	str	r2, [r3, #44]	@ tmp155, RCC_OscInitStruct.PLL.PLLSource
@ ../Core/Src/main.c:175:   RCC_OscInitStruct.PLL.PLLMUL = RCC_PLLMUL_4;
	.loc 1 175 32
	adds	r3, r7, r1	@ tmp156,, tmp197
	movs	r2, #128	@ tmp186,
	lsls	r2, r2, #11	@ tmp157, tmp186,
	str	r2, [r3, #48]	@ tmp157, RCC_OscInitStruct.PLL.PLLMUL
@ ../Core/Src/main.c:176:   RCC_OscInitStruct.PLL.PLLDIV = RCC_PLLDIV_2;
	.loc 1 176 32
	adds	r3, r7, r1	@ tmp158,, tmp198
	movs	r2, #128	@ tmp187,
	lsls	r2, r2, #15	@ tmp159, tmp187,
	str	r2, [r3, #52]	@ tmp159, RCC_OscInitStruct.PLL.PLLDIV
@ ../Core/Src/main.c:177:   if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
	.loc 1 177 7
	adds	r3, r7, r1	@ tmp160,, tmp199
	movs	r0, r3	@, tmp160
	bl	HAL_RCC_OscConfig		@
	subs	r3, r0, #0	@ tmp161,,
@ ../Core/Src/main.c:177:   if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
	.loc 1 177 6 discriminator 1
	beq	.L12		@,
@ ../Core/Src/main.c:179:     Error_Handler();
	.loc 1 179 5
	bl	Error_Handler		@
.L12:
@ ../Core/Src/main.c:184:   RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
	.loc 1 184 31
	movs	r1, #36	@ tmp200,
	adds	r3, r7, r1	@ tmp163,, tmp200
	movs	r2, #15	@ tmp164,
	str	r2, [r3]	@ tmp164, RCC_ClkInitStruct.ClockType
@ ../Core/Src/main.c:186:   RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
	.loc 1 186 34
	adds	r3, r7, r1	@ tmp165,, tmp201
	movs	r2, #3	@ tmp166,
	str	r2, [r3, #4]	@ tmp166, RCC_ClkInitStruct.SYSCLKSource
@ ../Core/Src/main.c:187:   RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
	.loc 1 187 35
	adds	r3, r7, r1	@ tmp167,, tmp202
	movs	r2, #0	@ tmp168,
	str	r2, [r3, #8]	@ tmp168, RCC_ClkInitStruct.AHBCLKDivider
@ ../Core/Src/main.c:188:   RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV1;
	.loc 1 188 36
	adds	r3, r7, r1	@ tmp169,, tmp203
	movs	r2, #0	@ tmp170,
	str	r2, [r3, #12]	@ tmp170, RCC_ClkInitStruct.APB1CLKDivider
@ ../Core/Src/main.c:189:   RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;
	.loc 1 189 36
	adds	r3, r7, r1	@ tmp171,, tmp204
	movs	r2, #0	@ tmp172,
	str	r2, [r3, #16]	@ tmp172, RCC_ClkInitStruct.APB2CLKDivider
@ ../Core/Src/main.c:191:   if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_1) != HAL_OK)
	.loc 1 191 7
	adds	r3, r7, r1	@ tmp173,, tmp205
	movs	r1, #1	@,
	movs	r0, r3	@, tmp173
	bl	HAL_RCC_ClockConfig		@
	subs	r3, r0, #0	@ tmp174,,
@ ../Core/Src/main.c:191:   if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_1) != HAL_OK)
	.loc 1 191 6 discriminator 1
	beq	.L13		@,
@ ../Core/Src/main.c:193:     Error_Handler();
	.loc 1 193 5
	bl	Error_Handler		@
.L13:
@ ../Core/Src/main.c:195:   PeriphClkInit.PeriphClockSelection = RCC_PERIPHCLK_LPTIM1;
	.loc 1 195 38
	movs	r3, r7	@ tmp176,
	movs	r2, #128	@ tmp177,
	str	r2, [r3]	@ tmp177, PeriphClkInit.PeriphClockSelection
@ ../Core/Src/main.c:196:   PeriphClkInit.LptimClockSelection = RCC_LPTIM1CLKSOURCE_LSE;
	.loc 1 196 37
	movs	r3, r7	@ tmp178,
	movs	r2, #192	@ tmp183,
	lsls	r2, r2, #12	@ tmp179, tmp183,
	str	r2, [r3, #28]	@ tmp179, PeriphClkInit.LptimClockSelection
@ ../Core/Src/main.c:198:   if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
	.loc 1 198 7
	movs	r3, r7	@ tmp180,
	movs	r0, r3	@, tmp180
	bl	HAL_RCCEx_PeriphCLKConfig		@
	subs	r3, r0, #0	@ tmp181,,
@ ../Core/Src/main.c:198:   if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
	.loc 1 198 6 discriminator 1
	beq	.L15		@,
@ ../Core/Src/main.c:200:     Error_Handler();
	.loc 1 200 5
	bl	Error_Handler		@
.L15:
@ ../Core/Src/main.c:202: }
	.loc 1 202 1
	nop
	mov	sp, r7	@,
	add	sp, sp, #116	@,,
	@ sp needed	@
	pop	{r4, r7, pc}
.L17:
	.align	2
.L16:
	.word	1073770496
	.word	-6145
	.word	1073876992
	.cfi_endproc
.LFE48:
	.size	SystemClock_Config, .-SystemClock_Config
	.section	.text.HAL_LPTIM_AutoReloadMatchCallback,"ax",%progbits
	.align	1
	.global	HAL_LPTIM_AutoReloadMatchCallback
	.syntax unified
	.code	16
	.thumb_func
	.type	HAL_LPTIM_AutoReloadMatchCallback, %function
HAL_LPTIM_AutoReloadMatchCallback:
.LFB49:
	.loc 1 206 69
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #8	@,,
	.cfi_def_cfa_offset 16
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
	str	r0, [r7, #4]	@ hlptim, hlptim
@ ../Core/Src/main.c:207:     HAL_LPTIM_Counter_Stop_IT(&hlptim1);
	.loc 1 207 5
	ldr	r3, .L19	@ tmp114,
	movs	r0, r3	@, tmp114
	bl	HAL_LPTIM_Counter_Stop_IT		@
@ ../Core/Src/main.c:208:     done = 1;
	.loc 1 208 10
	ldr	r3, .L19+4	@ tmp115,
	movs	r2, #1	@ tmp116,
	strb	r2, [r3]	@ tmp117, done
@ ../Core/Src/main.c:209: }
	.loc 1 209 1
	nop
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
.L20:
	.align	2
.L19:
	.word	hlptim1
	.word	done
	.cfi_endproc
.LFE49:
	.size	HAL_LPTIM_AutoReloadMatchCallback, .-HAL_LPTIM_AutoReloadMatchCallback
	.section	.text.Error_Handler,"ax",%progbits
	.align	1
	.global	Error_Handler
	.syntax unified
	.code	16
	.thumb_func
	.type	Error_Handler, %function
Error_Handler:
.LFB50:
	.loc 1 218 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
.LBB6:
.LBB7:
@ ../Drivers/CMSIS/Include/cmsis_gcc.h:142:   __ASM volatile ("cpsid i" : : : "memory");
	.file 2 "../Drivers/CMSIS/Include/cmsis_gcc.h"
	.loc 2 142 3
	.syntax divided
@ 142 "../Drivers/CMSIS/Include/cmsis_gcc.h" 1
	cpsid i	
@ 0 "" 2
@ ../Drivers/CMSIS/Include/cmsis_gcc.h:143: }
	.loc 2 143 1
	.thumb
	.syntax unified
	nop
.L22:
.LBE7:
.LBE6:
@ ../Core/Src/main.c:222:   while (1)
	.loc 1 222 9
	nop
	b	.L22		@
	.cfi_endproc
.LFE50:
	.size	Error_Handler, .-Error_Handler
	.text
.Letext0:
	.file 3 "D:\\ST\\STM32CubeIDE_2.1.1\\STM32CubeIDE\\plugins\\com.st.stm32cube.ide.mcu.externaltools.gnu-tools-for-stm32.14.3.rel1.win32_1.0.100.202602081740\\tools\\bin/../lib/gcc/arm-none-eabi/14.3.1/../../../../arm-none-eabi/include/machine/_default_types.h"
	.file 4 "D:\\ST\\STM32CubeIDE_2.1.1\\STM32CubeIDE\\plugins\\com.st.stm32cube.ide.mcu.externaltools.gnu-tools-for-stm32.14.3.rel1.win32_1.0.100.202602081740\\tools\\bin/../lib/gcc/arm-none-eabi/14.3.1/../../../../arm-none-eabi/include/sys/_stdint.h"
	.file 5 "../Drivers/CMSIS/Device/ST/STM32L0xx/Include/stm32l053xx.h"
	.file 6 "../Drivers/STM32L0xx_HAL_Driver/Inc/stm32l0xx_hal_def.h"
	.file 7 "../Drivers/STM32L0xx_HAL_Driver/Inc/stm32l0xx_hal_rcc.h"
	.file 8 "../Drivers/STM32L0xx_HAL_Driver/Inc/stm32l0xx_hal_rcc_ex.h"
	.file 9 "../Drivers/STM32L0xx_HAL_Driver/Inc/stm32l0xx_hal_lptim.h"
	.file 10 "../Core/Inc/lptim.h"
	.file 11 "../Drivers/STM32L0xx_HAL_Driver/Inc/stm32l0xx_hal_pwr.h"
	.file 12 "../Drivers/STM32L0xx_HAL_Driver/Inc/stm32l0xx_hal.h"
	.file 13 "../Core/Inc/gpio.h"
	.section	.debug_info,"",%progbits