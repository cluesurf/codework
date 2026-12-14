       IDENTIFICATION DIVISION.
       PROGRAM-ID. MACRO-DEMO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-A PIC 9(4).
       01 WS-B PIC 9(4).
       PROCEDURE DIVISION.
       REPLACE ==MAX-VALUE(10, 25)== BY ==FUNCTION MAX(10, 25)==
               ==MAX-VALUE(3 + 4, 6)== BY ==FUNCTION MAX(3 + 4, 6)==.
           COMPUTE WS-A = MAX-VALUE(10, 25).
           COMPUTE WS-B = MAX-VALUE(3 + 4, 6).
       REPLACE OFF.
           DISPLAY WS-A " " WS-B.
           STOP RUN.
