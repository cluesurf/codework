       IDENTIFICATION DIVISION.
       PROGRAM-ID. CASE-FOLD.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 TotalCount PIC 9(4) VALUE 0.
       PROCEDURE DIVISION.
           ADD 1 TO totalcount.
           ADD 1 TO totalcount.
           DISPLAY TOTALCOUNT.
           STOP RUN.
