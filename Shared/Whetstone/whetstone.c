/* --- Custom --- */
//#define PRINTOUT
//#define WHETSTONE_SINGLE_PRECISION	//default precision is double
/* --- End of Custom --- */

/*
 * C Converted Whetstone Double Precision Benchmark
 *		Version 1.2	22 March 1998
 *
 *	(c) Copyright 1998 Painter Engineering, Inc.
 *		All Rights Reserved.
 *
 *		Permission is granted to use, duplicate, and
 *		publish this text and program as long as it
 *		includes this entire comment block and limited
 *		rights reference.
 *
 * Converted by Rich Painter, Painter Engineering, Inc. based on the
 * www.netlib.org benchmark/whetstoned version obtained 16 March 1998.
 *
 * A novel approach was used here to keep the look and feel of the
 * FORTRAN version.  Altering the FORTRAN-based array indices,
 * starting at element 1, to start at element 0 for C, would require
 * numerous changes, including decrementing the variable indices by 1.
 * Instead, the array E1[] was declared 1 element larger in C.  This
 * allows the FORTRAN index range to function without any literal or
 * variable indices changes.  The array element E1[0] is simply never
 * used and does not alter the benchmark results.
 *
 * The major FORTRAN comment blocks were retained to minimize
 * differences between versions.  Modules N5 and N12, like in the
 * FORTRAN version, have been eliminated here.
 *
 * An optional command-line argument has been provided [-c] to
 * offer continuous repetition of the entire benchmark.
 * An optional argument for setting an alternate LOOP count is also
 * provided.  Define PRINTOUT to cause the POUT() function to print
 * outputs at various stages.  Final timing measurements should be
 * made with the PRINTOUT undefined.
 *
 * Questions and comments may be directed to the author at
 *			r.painter@ieee.org
 */
/*
C**********************************************************************
C     Benchmark #2 -- Double  Precision Whetstone (A001)
C
C     o	This is a REAL*8 version of
C	the Whetstone benchmark program.
C
C     o	DO-loop semantics are ANSI-66 compatible.
C
C     o	Final measurements are to be made with all
C	WRITE statements and FORMAT sttements removed.
C
C**********************************************************************   
*/

/* --- Custom --- */
/* Changes made:
*	-PRINTOUT define has been commented out;
*	-added WHETSTONE_SINGLE_PRECISION macro to switch between float and double;
*	-main() function changed to whetstone_main();
*	-time(0) replaced with HAL_GetTick();
*	-number of loops reduced to 1000;
*	-variables X1, X2, X3, X4, X, Y, Z, E1 are added
*	  to volatile whetstone_sink variable to prevent
*	  dead code optimisation;
*	-replaced printf() with whetstone_printf().
*/
/* --- End of Custom --- */

/* standard C library headers required */
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <math.h>

/* the following is optional depending on the timing function used */
/* --- Custom --- */
//#include <time.h>
#include <stdarg.h>
#include <stddef.h>
#include <stdint.h>
#include "main.h"

#ifndef WHETSTONE_LOOP
#define WHETSTONE_LOOP 1000L
#endif
/* --- End of Custom --- */

/* map the FORTRAN math functions, etc. to the C versions */
/* --- Custom --- */
//#define DSIN	sin
//#define DCOS	cos
//#define DATAN	atan
//#define DLOG	log
//#define DEXP	exp
//#define DSQRT	sqrt
#ifdef WHETSTONE_SINGLE_PRECISION
typedef float real;
#define RCONST(x)		x##f
#define WHETSTONE_PREC_STR	"float (SP)"
#define DSIN			sinf
#define DCOS			cosf
#define DATAN			atanf
#define DLOG			logf
#define DEXP			expf
#define DSQRT			sqrtf
#else
typedef double real;
#define RCONST(x)		x
#define WHETSTONE_PREC_STR	"double (DP)"
#define DSIN			sin
#define DCOS			cos
#define DATAN			atan
#define DLOG			log
#define DEXP			exp
#define DSQRT			sqrt
#endif
/* --- End of Custom --- */
#define IF		if

/* function prototypes */
/* --- Custom --- */
//void POUT(long N, long J, long K, double X1, double X2, double X3, double X4);
//void PA(double E[]);
//void P0(void);
//void P3(double X, double Y, double *Z);
//#define USAGE	"usage: whetdc [-c] [loops]\n"
void POUT(long N, long J, long K, real X1, real X2, real X3, real X4);
void PA(real E[]);
void P0(void);
void P3(real X, real Y, real *Z);

volatile real whetstone_sink = RCONST(0.0);
uint32_t whetstone_time_ms = 0;
double whetstone_kips = 0.0;
double whetstone_mwips = 0.0;
char whetstone_output[512];
static size_t whetstone_output_idx = 0;

static void whetstone_printf(const char *fmt, ...)
{
	if (whetstone_output_idx >= sizeof(whetstone_output) - 1) {
		return;
	}
	va_list args;
	va_start(args, fmt);
	int written = vsnprintf(&whetstone_output[whetstone_output_idx],
	                        sizeof(whetstone_output) - whetstone_output_idx,
	                        fmt, args);
	va_end(args);

	if (written > 0) {
		size_t adv = (size_t)written;
		if (whetstone_output_idx + adv >= sizeof(whetstone_output)) {
			whetstone_output_idx = sizeof(whetstone_output) - 1;
		} else {
			whetstone_output_idx += adv;
		}
	}
}
/* --- End of Custom --- */

/*
	COMMON T,T1,T2,E1(4),J,K,L
*/
/* --- Custom --- */
//double T,T1,T2,E1[5];
real T,T1,T2,E1[5];
/* --- End of Custom --- */
int J,K,L;


/* --- Custom --- */
//int
//main(int argc, char *argv[])
int whetstone_main(void)
/* --- End of Custom --- */
{
	/* used in the FORTRAN version */
	long I;
	long N1, N2, N3, N4, N6, N7, N8, N9, N10, N11;
/* --- Custom --- */
//	double X1,X2,X3,X4,X,Y,Z;
	real X1,X2,X3,X4,X,Y,Z;
/* --- End of Custom --- */
	long LOOP;
	int II, JJ;

	/* added for this version */
	long loopstart;
/* --- Custom --- */
//	long startsec, finisec;
//	float KIPS;
//	int continuous;
	uint32_t start_ms, finish_ms;

	whetstone_output_idx = 0;
	whetstone_output[0] = '\0';

	loopstart = WHETSTONE_LOOP;
//#ifdef SMALL_PROBLEM_SIZE
//	loopstart = 2500;
//#else
//	loopstart = 100000;		/* see the note about LOOP below */
//#endif
//	continuous = 0;
//
//	II = 1;		/* start at the first arg (temp use of II here) */
//	while (II < argc) {
//		if (strncmp(argv[II], "-c", 2) == 0 || argv[II][0] == 'c') {
//			continuous = 1;
//		} else if (atol(argv[II]) > 0) {
//			loopstart = atol(argv[II]);
//		} else {
//			fprintf(stderr, USAGE);
//			return(1);
//		}
//		II++;
//	}
/* --- End of Custom --- */

LCONT:
/*
C
C	Start benchmark timing at this point.
C
*/

/* --- Custom --- */
//	startsec = time(0);
	start_ms = HAL_GetTick();
/* --- End of Custom --- */

/*
C
C	The actual benchmark starts here.
C
*/
/* --- Custom --- */
//	T  = .499975;
//	T1 = 0.50025;
//	T2 = 2.0;
	T  = RCONST(0.499975);
	T1 = RCONST(0.50025);
	T2 = RCONST(2.0);
/* --- End of Custom --- */
/*
C
C	With loopcount LOOP=10, one million Whetstone instructions
C	will be executed in EACH MAJOR LOOP..A MAJOR LOOP IS EXECUTED
C	'II' TIMES TO INCREASE WALL-CLOCK TIMING ACCURACY.
C
	LOOP = 1000;
*/
	LOOP = loopstart;
	II   = 1;

	JJ = 1;

IILOOP:
	N1  = 0;
	N2  = 12 * LOOP;
	N3  = 14 * LOOP;
	N4  = 345 * LOOP;
	N6  = 210 * LOOP;
	N7  = 32 * LOOP;
	N8  = 899 * LOOP;
	N9  = 616 * LOOP;
	N10 = 0;
	N11 = 93 * LOOP;
/*
C
C	Module 1: Simple identifiers
C
*/
/* --- Custom --- */
//	X1  =  1.0;
//	X2  = -1.0;
//	X3  = -1.0;
//	X4  = -1.0;
	X1  = RCONST(1.0);
	X2  = RCONST(-1.0);
	X3  = RCONST(-1.0);
	X4  = RCONST(-1.0);
/* --- End of Custom --- */

	for (I = 1; I <= N1; I++) {
	    X1 = (X1 + X2 + X3 - X4) * T;
	    X2 = (X1 + X2 - X3 + X4) * T;
	    X3 = (X1 - X2 + X3 + X4) * T;
	    X4 = (-X1+ X2 + X3 + X4) * T;
	}
#ifdef PRINTOUT
	IF (JJ==II)POUT(N1,N1,N1,X1,X2,X3,X4);
#endif

/*
C
C	Module 2: Array elements
C
*/
/* --- Custom --- */
//	E1[1] =  1.0;
//	E1[2] = -1.0;
//	E1[3] = -1.0;
//	E1[4] = -1.0;
	E1[1] = RCONST(1.0);
	E1[2] = RCONST(-1.0);
	E1[3] = RCONST(-1.0);
	E1[4] = RCONST(-1.0);
/* --- End of Custom --- */

	for (I = 1; I <= N2; I++) {
	    E1[1] = ( E1[1] + E1[2] + E1[3] - E1[4]) * T;
	    E1[2] = ( E1[1] + E1[2] - E1[3] + E1[4]) * T;
	    E1[3] = ( E1[1] - E1[2] + E1[3] + E1[4]) * T;
	    E1[4] = (-E1[1] + E1[2] + E1[3] + E1[4]) * T;
	}

#ifdef PRINTOUT
	IF (JJ==II)POUT(N2,N3,N2,E1[1],E1[2],E1[3],E1[4]);
#endif

/*
C
C	Module 3: Array as parameter
C
*/
	for (I = 1; I <= N3; I++)
		PA(E1);

#ifdef PRINTOUT
	IF (JJ==II)POUT(N3,N2,N2,E1[1],E1[2],E1[3],E1[4]);
#endif

/*
C
C	Module 4: Conditional jumps
C
*/
	J = 1;
	for (I = 1; I <= N4; I++) {
		if (J == 1)
			J = 2;
		else
			J = 3;

		if (J > 2)
			J = 0;
		else
			J = 1;

		if (J < 1)
			J = 1;
		else
			J = 0;
	}

#ifdef PRINTOUT
	IF (JJ==II)POUT(N4,J,J,X1,X2,X3,X4);
#endif

/*
C
C	Module 5: Omitted
C 	Module 6: Integer arithmetic
C
*/

	J = 1;
	K = 2;
	L = 3;

	for (I = 1; I <= N6; I++) {
	    J = J * (K-J) * (L-K);
	    K = L * K - (L-J) * K;
	    L = (L-K) * (K+J);
	    E1[L-1] = J + K + L;
	    E1[K-1] = J * K * L;
	}

#ifdef PRINTOUT
	IF (JJ==II)POUT(N6,J,K,E1[1],E1[2],E1[3],E1[4]);
#endif

/*
C
C	Module 7: Trigonometric functions
C
*/
/* --- Custom --- */
//	X = 0.5;
//	Y = 0.5;
//
//	for (I = 1; I <= N7; I++) {
//		X = T * DATAN(T2*DSIN(X)*DCOS(X)/(DCOS(X+Y)+DCOS(X-Y)-1.0));
//		Y = T * DATAN(T2*DSIN(Y)*DCOS(Y)/(DCOS(X+Y)+DCOS(X-Y)-1.0));
//	}
	X = RCONST(0.5);
	Y = RCONST(0.5);

	for (I = 1; I <= N7; I++) {
		X = T * DATAN(T2*DSIN(X)*DCOS(X)/(DCOS(X+Y)+DCOS(X-Y)-RCONST(1.0)));
		Y = T * DATAN(T2*DSIN(Y)*DCOS(Y)/(DCOS(X+Y)+DCOS(X-Y)-RCONST(1.0)));
	}
/* --- End of Custom --- */

#ifdef PRINTOUT
	IF (JJ==II)POUT(N7,J,K,X,X,Y,Y);
#endif

/*
C
C	Module 8: Procedure calls
C
*/
/* --- Custom --- */
//	X = 1.0;
//	Y = 1.0;
//	Z = 1.0;
	X = RCONST(1.0);
	Y = RCONST(1.0);
	Z = RCONST(1.0);
/* --- End of Custom --- */

	for (I = 1; I <= N8; I++)
		P3(X,Y,&Z);

#ifdef PRINTOUT
	IF (JJ==II)POUT(N8,J,K,X,Y,Z,Z);
#endif

/*
C
C	Module 9: Array references
C
*/
	J = 1;
	K = 2;
	L = 3;
/* --- Custom --- */
//	E1[1] = 1.0;
//	E1[2] = 2.0;
//	E1[3] = 3.0;
	E1[1] = RCONST(1.0);
	E1[2] = RCONST(2.0);
	E1[3] = RCONST(3.0);
/* --- End of Custom --- */

	for (I = 1; I <= N9; I++)
		P0();

#ifdef PRINTOUT
	IF (JJ==II)POUT(N9,J,K,E1[1],E1[2],E1[3],E1[4]);
#endif

/*
C
C	Module 10: Integer arithmetic
C
*/
	J = 2;
	K = 3;

	for (I = 1; I <= N10; I++) {
	    J = J + K;
	    K = J + K;
	    J = K - J;
	    K = K - J - J;
	}

#ifdef PRINTOUT
	IF (JJ==II)POUT(N10,J,K,X1,X2,X3,X4);
#endif

/*
C
C	Module 11: Standard functions
C
*/
/* --- Custom --- */
//	X = 0.75;
	X = RCONST(0.75);
/* --- End of Custom --- */

	for (I = 1; I <= N11; I++)
		X = DSQRT(DEXP(DLOG(X)/T1));

#ifdef PRINTOUT
	IF (JJ==II)POUT(N11,J,K,X,X,X,X);
#endif

/*
C
C      THIS IS THE END OF THE MAJOR LOOP.
C
*/
	if (++JJ <= II)
		goto IILOOP;

/*
C
C      Stop benchmark timing at this point.
C
*/

/* --- Custom --- */
//	finisec = time(0);
	finish_ms = HAL_GetTick();

	/* Prevent -O3 dead-code elimination */
	whetstone_sink = X1 + X2 + X3 + X4 + X + Y + Z + E1[1] + E1[2] + E1[3] + E1[4];
/* --- End of Custom --- */

/*
C----------------------------------------------------------------
C      Performance in Whetstone KIP's per second is given by
C
C	(100*LOOP*II)/TIME
C
C      where TIME is in seconds.
C--------------------------------------------------------------------
*/

/* --- Custom --- */
//	printf("\n");
//#if 0
//	if (finisec-startsec <= 0) {
//		printf("Insufficient duration- Increase the LOOP count\n");
//		return(1);
//	}
//
//	printf("Loops: %ld, Iterations: %d, Duration: %ld sec.\n",
//			LOOP, II, finisec-startsec);
//
//	KIPS = (100.0*LOOP*II)/(float)(finisec-startsec);
//	if (KIPS >= 1000.0)
//		printf("C Converted Double Precision Whetstones: %.1f MIPS\n", KIPS/1000.0);
//	else
//		printf("C Converted Double Precision Whetstones: %.1f KIPS\n", KIPS);
//#endif
//	if (continuous)
//		goto LCONT;

	whetstone_time_ms = finish_ms - start_ms;
	if (whetstone_time_ms == 0) {
		whetstone_printf("Insufficient duration - Increase WHETSTONE_LOOP\r\n");
		return 1;
	}

	double time_sec = (double)whetstone_time_ms / 1000.0;
	whetstone_kips  = (100.0 * (double)LOOP * (double)II) / time_sec;
	whetstone_mwips = whetstone_kips / 1000.0;

	uint32_t mwips_int  = (uint32_t)whetstone_mwips;
	uint32_t mwips_frac = (uint32_t)((whetstone_mwips - (double)mwips_int) * 1000.0);

	whetstone_printf("Precision: %s | Loops: %ld, Iterations: %d, Duration: %lu ms | Speed: %lu.%03lu MWIPS (%lu KIPS)\r\n",
	                 WHETSTONE_PREC_STR,
	                 LOOP, II,
	                 (unsigned long)whetstone_time_ms,
	                 (unsigned long)mwips_int,
	                 (unsigned long)mwips_frac,
	                 (unsigned long)whetstone_kips);
/* --- End of Custom --- */

	return(0);
}

/* --- Custom --- */
//void
//PA(double E[])
void
PA(real E[])
/* --- End of Custom --- */
{
	J = 0;

L10:
	E[1] = ( E[1] + E[2] + E[3] - E[4]) * T;
	E[2] = ( E[1] + E[2] - E[3] + E[4]) * T;
	E[3] = ( E[1] - E[2] + E[3] + E[4]) * T;
	E[4] = (-E[1] + E[2] + E[3] + E[4]) / T2;
	J += 1;

	if (J < 6)
		goto L10;
}

void
P0(void)
{
	E1[J] = E1[K];
	E1[K] = E1[L];
	E1[L] = E1[J];
}

/* --- Custom --- */
//void
//P3(double X, double Y, double *Z)
//{
//	double X1, Y1;
void
P3(real X, real Y, real *Z)
{
	real X1, Y1;
/* --- End of Custom --- */

	X1 = X;
	Y1 = Y;
	X1 = T * (X1 + Y1);
	Y1 = T * (X1 + Y1);
	*Z  = (X1 + Y1) / T2;
}

#ifdef PRINTOUT
/* --- Custom --- */
//void
//POUT(long N, long J, long K, double X1, double X2, double X3, double X4)
void
POUT(long N, long J, long K, real X1, real X2, real X3, real X4)
/* --- End of Custom --- */
{
	printf("%7ld %7ld %7ld %12.4e %12.4e %12.4e %12.4e\n",
						N, J, K, X1, X2, X3, X4);
}
#endif
