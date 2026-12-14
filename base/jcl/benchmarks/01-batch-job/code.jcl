//*--------------------------------------------------------------------*
//* REUSABLE JCL PROCEDURE: EMIT GREETING VIA IEBGENER                 *
//*--------------------------------------------------------------------*
//HELLO01  PROC OUTCLS='*'
//GENSTEP  EXEC PGM=IEBGENER
//SYSPRINT DD   SYSOUT=&OUTCLS
//SYSIN    DD   DUMMY
//SYSUT2   DD   SYSOUT=&OUTCLS
//         PEND
