//HELLOJOB JOB  (CODEWORK),'BATCH HELLO',CLASS=A,MSGCLASS=H,NOTIFY=&SYSUID
//*--------------------------------------------------------------------*
//* HARNESS INVOKING HELLO01 WITH INSTREAM GREETING AND RC CHECK       *
//*--------------------------------------------------------------------*
//RUN01    EXEC HELLO01,OUTCLS='*'
//GENSTEP.SYSUT1 DD *
Hello, world!
/*
//CHECK01  IF   (RUN01.GENSTEP.RC = 0) THEN
//OKSTEP   EXEC PGM=IEFBR14
//         ELSE
//FAILSTEP EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
  SET MAXCC = 8
/*
//         ENDIF
//
