//* GREET: Format greeting string using &NAME symbolic parameter
//LSPJOB   JOB (ACCT),'LSP NAV',CLASS=A
//GREET    PROC NAME='Ada'
//SAY      EXEC PGM=ECHO,PARM='Hello, &NAME!'
//SYSPRINT DD SYSOUT=*
//         PEND
//STEP01   EXEC GREET,NAME='Ada'
