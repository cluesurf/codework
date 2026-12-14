//*--------------------------------------------------------------------*
//* REUSABLE JCL PROCEDURE: DATASET ALLOCATION AND DETERMINISTIC SORT  *
//*--------------------------------------------------------------------*
//ALLOC02  PROC HLQ='CODEWORK',ENV='DEV'
//CLEANUP  EXEC PGM=IEFBR14
//DELOUT   DD   DSN=&HLQ..&ENV..SORTED.DATA,
//              DISP=(MOD,DELETE,DELETE),
//              UNIT=SYSDA,SPACE=(TRK,(1,1))
//*
//ALLOCDS  EXEC PGM=IEFBR14
//NEWOUT   DD   DSN=&HLQ..&ENV..SORTED.DATA,
//              DISP=(NEW,CATLG,DELETE),
//              UNIT=SYSDA,
//              SPACE=(TRK,(5,2),RLSE),
//              DCB=(RECFM=FB,LRECL=80,BLKSIZE=0)
//*
//SORTSTEP EXEC PGM=SORT,COND=(0,NE,ALLOCDS)
//SYSOUT   DD   SYSOUT=*
//SORTIN   DD   DSN=&&RAWDATA,DISP=(OLD,DELETE)
//SORTOUT  DD   DSN=&HLQ..&ENV..SORTED.DATA,DISP=OLD
//SORTWK01 DD   UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSIN    DD   *
  INCLUDE COND=(1,4,CH,EQ,C'ACTV')
  SORT FIELDS=(6,16,CH,A,23,8,ZD,D)
/*
//         PEND
