//CONTJOB  JOB (ACCT),'CONTINUATION',
//             CLASS=A,
//             MSGCLASS=X
//STEP01   EXEC PGM=SUMCALC,
//             PARM='10+20+30=60',
//             REGION=0M
//OUTFILE  DD SYSOUT=*
