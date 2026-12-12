/*
 *
 *	"DHRYSTONE" Benchmark Program
 *
 *	Version:	C/1.1, 12/01/84
 *
 *	Date:		PROGRAM updated 01/06/86, COMMENTS changed 01/31/87
 *
 *	Author:		Reinhold P. Weicker,  CACM Vol 27, No 10, 10/84 pg. 1013
 *			Translated from ADA by Rick Richardson
 *			Every method to preserve ADA-likeness has been used,
 *			at the expense of C-ness.
 *
 *	Compile:	cc -O dry.c -o drynr			: No registers
 *			cc -O -DREG=register dry.c -o dryr	: Registers
 *
 *	Defines:	Defines are provided for old C compiler's
 *			which don't have enums, and can't assign structures.
 *			The time(2) function is library dependent; Most
 *			return the time in seconds, but beware of some, like
 *			Aztec C, which return other units.
 *			The LOOPS define is initially set for 50000 loops.
 *			If you have a machine with large integers and is
 *			very fast, please change this number to 500000 to
 *			get better accuracy.  Please select the way to
 *			measure the execution time using the TIME define.
 *			For single user machines, time(2) is adequate. For
 *			multi-user machines where you cannot get single-user
 *			access, use the times(2) function.  If you have
 *			neither, use a stopwatch in the dead of night.
 *			Use a "printf" at the point marked "start timer"
 *			to begin your timings. DO NOT use the UNIX "time(1)"
 *			command, as this will measure the total time to
 *			run this program, which will (erroneously) include
 *			the time to malloc(3) storage and to compute the
 *			time it takes to do nothing.
 *
 *	Run:		drynr; dryr
 *
 *	Results:	If you get any new machine/OS results, please send to:
 *
 *				ihnp4!castor!pcrat!rick
 *
 *			and thanks to all that do.
 *
 *	Note:		I order the list in increasing performance of the
 *			"with registers" benchmark.  If the compiler doesn't
 *			provide register variables, then the benchmark
 *			is the same for both REG and NOREG.
 *
 *	PLEASE:		Send complete information about the machine type,
 *			clock speed, OS and C manufacturer/version.  If
 *			the machine is modified, tell me what was done.
 *			On UNIX, execute uname -a and cc -V to get this info.
 *
 *	80x8x NOTE:	80x8x benchers: please try to do all memory models
 *			for a particular compiler.
 *
 *
 *	The following program contains statements of a high-level programming
 *	language (C) in a distribution considered representative:
 *
 *	assignments			53%
 *	control statements		32%
 *	procedure, function calls	15%
 *
 *	100 statements are dynamically executed.  The program is balanced with
 *	respect to the three aspects:
 *		- statement type
 *		- operand type (for simple data types)
 *		- operand access
 *			operand global, local, parameter, or constant.
 *
 *	The combination of these three aspects is balanced only approximately.
 *
 *	The program does not compute anything meaningfull, but it is
 *	syntactically and semantically correct.
 *
 */

/* --- Custom --- */
/* Changes made:
*	-removed CLOCK define and set HZ to 1000;
*	-replaced LOOPS with DHRYSTONE_LOOPS;
*	-added DHRYSTONE_SMALL_RAM so MCUs with
*	  smaller RAM size can run the benchmark;
*	-multiple variables are added to volatile
*	  dhrystone_sink variable to prevent dead
*	  code optimisation;
*	-updated function headers for compatibility
*	  with modern compilers;
*	-replaced printf() with dhrystone_printf().
*/
/* --- End of Custom --- */

/*#include "defns.h"*/

#include <stdlib.h>
/* --- Custom --- */
//#include <time.h>
#include <stdarg.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include "main.h"

/* Default loop count (override via -DDHRYSTONE_LOOPS=... in project settings) */
#ifndef DHRYSTONE_LOOPS
#define DHRYSTONE_LOOPS 500000L
#endif

/* Define DHRYSTONE_SMALL_RAM for MCUs with <= 8 KB SRAM (e.g. STM32L053C8T6).
 * Max accessed index in Proc8 is Array2Glob[28][9], so [30][30] (3600 B) fits in 8 KB SRAM. */
#ifdef DHRYSTONE_SMALL_RAM
#define ARR2_DIM 30
#else
#define ARR2_DIM 51
#endif

/* Define DHRYSTONE_NOINLINE to prevent cross-procedure inlining at -O3 */
#ifdef DHRYSTONE_NOINLINE
#define DHRY_FUNC_ATTR __attribute__((noinline))
#else
#define DHRY_FUNC_ATTR
#endif
/* --- End of Custom --- */

/* Define if should use homemade str* functions. */

/*#define MYSTRFNS */

/* Accuracy of timings and human fatigue controlled by next two lines */
/* --- Custom --- */
//#ifdef SMALL_PROBLEM_SIZE
//#define LOOPS	2000000
//#else
//#define LOOPS	100000000
//#endif
#define LOOPS	DHRYSTONE_LOOPS
/* --- End of Custom --- */

/* Compiler dependent options */
#undef	NOENUM			/* Define if compiler has no enum's */
#undef	NOSTRUCTASSIGN		/* Define if compiler can't assign structures */

/* define only one of the next three defines */
/* --- Custom --- */
//#define CLOCK
/* --- End of Custom --- */
/*#define TIMES			/* Use times(2) time function */
/*#define TIME			/* Use time(2) time function */

/* define the granularity of your times(2) function (when used) */
/*#define HZ	50		/* times(2) returns 1/50 second (europe?) */
/* --- Custom --- */
//#define HZ	60		/* times(2) returns 1/60 second (most) */
#define HZ	1000
/* --- End of Custom --- */
/*#define HZ	100		/* times(2) returns 1/100 second (WECo) */

/* for compatibility with goofed up version */
/*#undef GOOF			/* Define if you want the goofed up version */

#ifdef GOOF
char	Version[] = "1.0";
#else
char	Version[] = "1.1";
#endif

#ifdef	NOSTRUCTASSIGN
#define	structassign(d, s)	memcpy(&(d), &(s), sizeof(d))
#else
#define	structassign(d, s)	d = s
#endif

#ifdef	NOENUM
#define	Ident1	1
#define	Ident2	2
#define	Ident3	3
#define	Ident4	4
#define	Ident5	5
typedef int	Enumeration;
#else
typedef enum	{Ident1, Ident2 = 10000, Ident3, Ident4, Ident5} Enumeration;
#endif

typedef int	OneToThirty;
typedef int	OneToFifty;
typedef char	CapitalLetter;
typedef char	String30[31];
typedef int	Array1Dim[51];
/* --- Custom --- */
//typedef int	Array2Dim[51][51];
typedef int	Array2Dim[ARR2_DIM][ARR2_DIM];
/* --- End of Custom --- */

struct	Record
{
	struct Record		*PtrComp;
	Enumeration		Discr;
	Enumeration		EnumComp;
	OneToFifty		IntComp;
	String30		StringComp;
};

typedef struct Record 	RecordType;
typedef RecordType *	RecordPtr;
typedef int		boolean;

#define	TRUE		1
#define	FALSE		0

#ifndef REG
#define	REG
#endif

/* --- Custom --- */
//extern Enumeration	Func1();
//extern boolean		Func2();
DHRY_FUNC_ATTR Enumeration	Func1(CapitalLetter CharPar1, CapitalLetter CharPar2);
DHRY_FUNC_ATTR boolean		Func2(String30 StrParI1, String30 StrParI2);
/* --- End of Custom --- */

#ifdef TIMES
#include <sys/types.h>
#include <sys/times.h>
#endif

#include <string.h>

/* --- Custom --- */
//int Proc0();
//int Proc1();
//int Proc2();
//int Proc3();
//int Proc4();
//int Proc5();
//int Proc6();
//int Proc7();
//int Proc8();
int Proc0(void);
DHRY_FUNC_ATTR void Proc1(REG RecordPtr PtrParIn);
DHRY_FUNC_ATTR void Proc2(OneToFifty *IntParIO);
DHRY_FUNC_ATTR void Proc3(RecordPtr *PtrParOut);
DHRY_FUNC_ATTR void Proc4(void);
DHRY_FUNC_ATTR void Proc5(void);
DHRY_FUNC_ATTR void Proc6(REG Enumeration EnumParIn, REG Enumeration *EnumParOut);
DHRY_FUNC_ATTR void Proc7(OneToFifty IntParI1, OneToFifty IntParI2, OneToFifty *IntParOut);
DHRY_FUNC_ATTR void Proc8(Array1Dim Array1Par, Array2Dim Array2Par, OneToFifty IntParI1, OneToFifty IntParI2);

volatile int dhrystone_sink = 0;
uint32_t dhrystone_time_ms = 0;
double   dhrystone_per_sec = 0.0;
double   dhrystone_dmips   = 0.0;
uint8_t  dhrystone_valid   = 0;
char     dhrystone_output[512];
static size_t dhrystone_output_idx = 0;

static void dhrystone_printf(const char *fmt, ...)
{
	if (dhrystone_output_idx >= sizeof(dhrystone_output) - 1) {
		return;
	}
	va_list args;
	va_start(args, fmt);
	int written = vsnprintf(&dhrystone_output[dhrystone_output_idx],
	                        sizeof(dhrystone_output) - dhrystone_output_idx,
	                        fmt, args);
	va_end(args);

	if (written > 0) {
		size_t adv = (size_t)written;
		if (dhrystone_output_idx + adv >= sizeof(dhrystone_output)) {
			dhrystone_output_idx = sizeof(dhrystone_output) - 1;
		} else {
			dhrystone_output_idx += adv;
		}
	}
}
/* --- End of Custom --- */

/* --- Custom --- */
//main()
//{
//	Proc0();
//        return 0;
//}
int dhrystone_main(void)
{
	return Proc0();
}
/* --- End of Custom --- */

/*
 * Package 1
 */
int		IntGlob;
boolean		BoolGlob;
char		Char1Glob;
char		Char2Glob;
Array1Dim	Array1Glob;
Array2Dim	Array2Glob;
RecordPtr	PtrGlb;
RecordPtr	PtrGlbNext;

/* --- Custom --- */
//Proc0()
int Proc0(void)
/* --- End of Custom --- */
{
	OneToFifty		IntLoc1;
	REG OneToFifty		IntLoc2;
	OneToFifty		IntLoc3;
	REG char		CharLoc;
	REG char		CharIndex;
	Enumeration	 	EnumLoc;
	String30		String1Loc;
	String30		String2Loc;
	register unsigned int	i;

/* --- Custom --- */
	uint32_t		starttime_ms;
	uint32_t		endtime_ms;
	uint32_t		benchtime_ms;

	dhrystone_output_idx = 0;
	dhrystone_output[0] = '\0';
	dhrystone_valid = 0;
/* --- End of Custom --- */

#ifdef CLOCK
	long			starttime;
	long			benchtime;
	long			nulltime;

	starttime = clock();
	for (i = 0; i < LOOPS; ++i);
	nulltime = clock() - starttime; /* Computes overhead of looping */
#endif
#ifdef TIME
	long			time();
	long			starttime;
	long			benchtime;
	long			nulltime;

	starttime = time( (long *) 0);
	for (i = 0; i < LOOPS; ++i);
	nulltime = time( (long *) 0) - starttime; /* Computes o'head of loop */
#endif
#ifdef TIMES
	time_t			starttime;
	time_t			benchtime;
	time_t			nulltime;
	struct tms		tms;

	times(&tms); starttime = tms.tms_utime;
	for (i = 0; i < LOOPS; ++i);
	times(&tms);
	nulltime = tms.tms_utime - starttime; /* Computes overhead of looping */
#endif

	PtrGlbNext = (RecordPtr) malloc(sizeof(RecordType));
	PtrGlb = (RecordPtr) malloc(sizeof(RecordType));
/* --- Custom --- */
	if (PtrGlbNext == NULL || PtrGlb == NULL)
	{
		dhrystone_printf("ERROR: malloc failed - increase Heap Size!\r\n");
		return 1;
	}
/* --- End of Custom --- */
	PtrGlb->PtrComp = PtrGlbNext;
	PtrGlb->Discr = Ident1;
	PtrGlb->EnumComp = Ident3;
	PtrGlb->IntComp = 40;
	strcpy(PtrGlb->StringComp, "DHRYSTONE PROGRAM, SOME STRING");
#ifndef	GOOF
	strcpy(String1Loc, "DHRYSTONE PROGRAM, 1'ST STRING");	/*GOOF*/
#endif
	Array2Glob[8][7] = 10;	/* Was missing in published program */

/*****************
-- Start Timer --
*****************/
/* --- Custom --- */
	starttime_ms = HAL_GetTick();
/* --- End of Custom --- */
#ifdef CLOCK
	starttime = clock();
#endif
#ifdef TIME
	starttime = time( (long *) 0);
#endif
#ifdef TIMES
	times(&tms); starttime = tms.tms_utime;
#endif
	for (i = 0; i < LOOPS; ++i)
	{
		Proc5();
		Proc4();
		IntLoc1 = 2;
		IntLoc2 = 3;
		strcpy(String2Loc, "DHRYSTONE PROGRAM, 2'ND STRING");
		EnumLoc = Ident2;
		BoolGlob = ! Func2(String1Loc, String2Loc);
		while (IntLoc1 < IntLoc2)
		{
			IntLoc3 = 5 * IntLoc1 - IntLoc2;
			Proc7(IntLoc1, IntLoc2, &IntLoc3);
			++IntLoc1;
		}
		Proc8(Array1Glob, Array2Glob, IntLoc1, IntLoc3);
		Proc1(PtrGlb);
		for (CharIndex = 'A'; CharIndex <= Char2Glob; ++CharIndex)
			if (EnumLoc == Func1(CharIndex, 'C'))
				Proc6(Ident1, &EnumLoc);
		IntLoc3 = IntLoc2 * IntLoc1;
		IntLoc2 = IntLoc3 / IntLoc1;
		IntLoc2 = 7 * (IntLoc3 - IntLoc2) - IntLoc1;
		Proc2(&IntLoc1);
	}

/*****************
-- Stop Timer --
*****************/

/* --- Custom --- */
	endtime_ms = HAL_GetTick();
	benchtime_ms = endtime_ms - starttime_ms;
	dhrystone_time_ms = benchtime_ms;

	/* Prevent -O3 dead-code elimination */
	dhrystone_sink = IntGlob + BoolGlob + (int)Char1Glob + (int)Char2Glob +
	                 Array1Glob[8] + Array2Glob[8][7] +
	                 PtrGlb->IntComp + PtrGlbNext->IntComp +
	                 IntLoc1 + IntLoc2 + IntLoc3 + (int)EnumLoc;

	/* Verify final variable states against Dhrystone 1.1 reference values */
	if (IntGlob == 5 &&
	    BoolGlob == 1 &&
	    Char1Glob == 'A' &&
	    Char2Glob == 'B' &&
	    Array1Glob[8] == 7 &&
	    Array2Glob[8][7] == (10 + (int)LOOPS) &&
	    PtrGlb->IntComp == 5 &&
	    PtrGlbNext->IntComp == 5 &&
	    IntLoc1 == 7 &&
	    IntLoc2 == 39 &&
	    IntLoc3 == 9 &&
	    EnumLoc == Ident2)
	{
		dhrystone_valid = 1;
	}

	if (benchtime_ms < 2000)
	{
		dhrystone_printf("Measured time too small (< 2000 ms) - increase DHRYSTONE_LOOPS\r\n");
	}
	else
	{
		double time_sec = (double)benchtime_ms / (double)HZ;
		dhrystone_per_sec = (double)LOOPS / time_sec;
		dhrystone_dmips   = dhrystone_per_sec / 1757.0;

		uint32_t dmips_int  = (uint32_t)dhrystone_dmips;
		uint32_t dmips_frac = (uint32_t)((dhrystone_dmips - (double)dmips_int) * 1000.0);

		dhrystone_printf("Dhrystone(%s) | Runs: %ld | Time: %lu ms | Valid: %u | Speed: %lu.%03lu DMIPS (%lu Dhrystones/s)\r\n",
		                 Version,
		                 (long)LOOPS,
		                 (unsigned long)dhrystone_time_ms,
		                 (unsigned int)dhrystone_valid,
		                 (unsigned long)dmips_int,
		                 (unsigned long)dmips_frac,
		                 (unsigned long)dhrystone_per_sec);
	}

	free(PtrGlb);
	free(PtrGlbNext);

	return 0;
/* --- End of Custom --- */

#if 0
#ifdef CLOCK
	benchtime = ( clock() - starttime - nulltime )/ CLK_TCK;
	printf("Dhrystone(%s) time for %ld passes = %ld\n",
		Version,
		(long) LOOPS, benchtime);
	printf("This machine benchmarks at %ld dhrystones/second\n",
		(long) LOOPS / benchtime
	);
#endif
#ifdef TIME
	benchtime = time( (long *) 0) - starttime - nulltime;
	printf("Dhrystone(%s) time for %ld passes = %ld\n",
		Version,
		(long) LOOPS, benchtime);
	printf("This machine benchmarks at %ld dhrystones/second\n",
		((long) LOOPS) / benchtime);
#endif
#ifdef TIMES
	times(&tms);
	benchtime = tms.tms_utime - starttime - nulltime;
	printf("Dhrystone(%s) time for %ld passes = %ld\n",
		Version,
		(long) LOOPS, benchtime/HZ);
	printf("This machine benchmarks at %ld dhrystones/second\n",
		((long) LOOPS) * HZ / benchtime);
#endif
#endif
}

/* --- Custom --- */
//Proc1(PtrParIn)
//REG RecordPtr	PtrParIn;
DHRY_FUNC_ATTR void Proc1(REG RecordPtr PtrParIn)
/* --- End of Custom --- */
{
#define	NextRecord	(*(PtrParIn->PtrComp))

/*	structassign(NextRecord, *PtrGlb); */
	PtrParIn->IntComp = 5;
	NextRecord.IntComp = PtrParIn->IntComp;
	NextRecord.PtrComp = PtrParIn->PtrComp;
/*	Proc3(NextRecord.PtrComp);  */
/*	if (NextRecord.Discr == Ident1)
	{
		NextRecord.IntComp = 6;
		Proc6(PtrParIn->EnumComp, &NextRecord.EnumComp);
		NextRecord.PtrComp = PtrGlb->PtrComp;
		Proc7(NextRecord.IntComp, 10, &NextRecord.IntComp);
	}
	else
		structassign(*PtrParIn, NextRecord);
*/

#undef	NextRecord
}

/* --- Custom --- */
//Proc2(IntParIO)
//OneToFifty	*IntParIO;
DHRY_FUNC_ATTR void Proc2(OneToFifty *IntParIO)
/* --- End of Custom --- */
{
	REG OneToFifty		IntLoc;
	REG Enumeration		EnumLoc;

	IntLoc = *IntParIO + 10;
	for(;;)
	{
		if (Char1Glob == 'A')
		{
			--IntLoc;
			*IntParIO = IntLoc - IntGlob;
			EnumLoc = Ident1;
		}
		if (EnumLoc == Ident1)
			break;
	}
}

/* --- Custom --- */
//Proc3(PtrParOut)
//RecordPtr	*PtrParOut;
DHRY_FUNC_ATTR void Proc3(RecordPtr *PtrParOut)
/* --- End of Custom --- */
{
	if (PtrGlb != NULL)
		*PtrParOut = PtrGlb->PtrComp;
	else
		IntGlob = 100;
	Proc7(10, IntGlob, &PtrGlb->IntComp);
}

/* --- Custom --- */
//Proc4()
DHRY_FUNC_ATTR void Proc4(void)
/* --- End of Custom --- */
{
	REG boolean	BoolLoc;

	BoolLoc = Char1Glob == 'A';
	BoolLoc |= BoolGlob;
	Char2Glob = 'B';
}

/* --- Custom --- */
//Proc5()
DHRY_FUNC_ATTR void Proc5(void)
/* --- End of Custom --- */
{
	Char1Glob = 'A';
	BoolGlob = FALSE;
}

/* --- Custom --- */
//extern boolean Func3();
DHRY_FUNC_ATTR boolean Func3(REG Enumeration EnumParIn);

//Proc6(EnumParIn, EnumParOut)
//REG Enumeration	EnumParIn;
//REG Enumeration	*EnumParOut;
DHRY_FUNC_ATTR void Proc6(REG Enumeration EnumParIn, REG Enumeration *EnumParOut)
/* --- End of Custom --- */
{
	*EnumParOut = EnumParIn;
	if (! Func3(EnumParIn) )
		*EnumParOut = Ident4;
	switch (EnumParIn)
	{
	case Ident1:	*EnumParOut = Ident1; break;
	case Ident2:	if (IntGlob > 100) *EnumParOut = Ident1;
			else *EnumParOut = Ident4;
			break;
	case Ident3:	*EnumParOut = Ident2; break;
	case Ident4:	break;
	case Ident5:	*EnumParOut = Ident3;
	}
}

/* --- Custom --- */
//Proc7(IntParI1, IntParI2, IntParOut)
//OneToFifty	IntParI1;
//OneToFifty	IntParI2;
//OneToFifty	*IntParOut;
DHRY_FUNC_ATTR void Proc7(OneToFifty IntParI1, OneToFifty IntParI2, OneToFifty *IntParOut)
/* --- End of Custom --- */
{
	REG OneToFifty	IntLoc;

	IntLoc = IntParI1 + 2;
	*IntParOut = IntParI2 + IntLoc;
}

/* --- Custom --- */
//Proc8(Array1Par, Array2Par, IntParI1, IntParI2)
//Array1Dim	Array1Par;
//Array2Dim	Array2Par;
//OneToFifty	IntParI1;
//OneToFifty	IntParI2;
DHRY_FUNC_ATTR void Proc8(Array1Dim Array1Par, Array2Dim Array2Par, OneToFifty IntParI1, OneToFifty IntParI2)
/* --- End of Custom --- */
{
	REG OneToFifty	IntLoc;
	REG OneToFifty	IntIndex;

	IntLoc = IntParI1 + 5;
	Array1Par[IntLoc] = IntParI2;
	Array1Par[IntLoc+1] = Array1Par[IntLoc];
	Array1Par[IntLoc+30] = IntLoc;
	for (IntIndex = IntLoc; IntIndex <= (IntLoc+1); ++IntIndex)
		Array2Par[IntLoc][IntIndex] = IntLoc;
	++Array2Par[IntLoc][IntLoc-1];
	Array2Par[IntLoc+20][IntLoc] = Array1Par[IntLoc];
	IntGlob = 5;
}

/* --- Custom --- */
//Enumeration Func1(CharPar1, CharPar2)
//CapitalLetter	CharPar1;
//CapitalLetter	CharPar2;
DHRY_FUNC_ATTR Enumeration Func1(CapitalLetter CharPar1, CapitalLetter CharPar2)
/* --- End of Custom --- */
{
	REG CapitalLetter	CharLoc1;
	REG CapitalLetter	CharLoc2;

	CharLoc1 = CharPar1;
	CharLoc2 = CharLoc1;
	if (CharLoc2 != CharPar2)
		return (Ident1);
	else
		return (Ident2);
}

/* --- Custom --- */
//boolean Func2(StrParI1, StrParI2)
//String30	StrParI1;
//String30	StrParI2;
DHRY_FUNC_ATTR boolean Func2(String30 StrParI1, String30 StrParI2)
/* --- End of Custom --- */
{
	REG OneToThirty		IntLoc;
	REG CapitalLetter	CharLoc;

	IntLoc = 1;
	while (IntLoc <= 1)
		if (Func1(StrParI1[IntLoc], StrParI2[IntLoc+1]) == Ident1)
		{
			CharLoc = 'A';
			++IntLoc;
		}
	if (CharLoc >= 'W' && CharLoc <= 'Z')
		IntLoc = 7;
	if (CharLoc == 'X')
		return(TRUE);
	else
	{
		if (strcmp(StrParI1, StrParI2) > 0)
		{
			IntLoc += 7;
			return (TRUE);
		}
		else
			return (FALSE);
	}
}

/* --- Custom --- */
//boolean Func3(EnumParIn)
//REG Enumeration	EnumParIn;
DHRY_FUNC_ATTR boolean Func3(REG Enumeration EnumParIn)
/* --- End of Custom --- */
{
	REG Enumeration	EnumLoc;

	EnumLoc = EnumParIn;
	if (EnumLoc == Ident3) return (TRUE);
	return (FALSE);
}

#ifdef	NOSTRUCTASSIGN
memcpy(d, s, l)
register char	*d;
register char	*s;
register int	l;
{
	while (l--) *d++ = *s++;
}
#endif

#ifdef MYSTRFNS

strcpy(s1, s2)
char *s1, *s2;
{
    while (*s1++ = *s2++);
}

strcat(s1, s2)
char *s1, *s2;
{
    while (*s1++);
    s1--;
    while (*s1++ = *s2++);
}

strcmp(s1, s2)
char *s1, *s2;
{
    while (*s1++ == *s2++);
    if (*s1 == 0) {
	if (*s2 == 0) {
	    return 0;
	} else {
	    return -1;
	}
    } else {
	if (*s2 == 0) {
	    return 1;
	} else {
	    return (*(--s1) - *(--s2));
	}
    }
}

#endif
