       IDENTIFICATION DIVISION.
       PROGRAM-ID. SHORT-CIRCUIT.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-DIVISOR  PIC S9(4) VALUE 0.
       01 WS-DIVIDEND PIC S9(4) VALUE 10.
       01 WS-PROBE    PIC 9(4) VALUE 0.
       PROCEDURE DIVISION.
           IF WS-DIVISOR NOT = 0 AND
              FUNCTION REM(WS-DIVIDEND, WS-DIVISOR) = 0
               DISPLAY "DIVIDES"
           ELSE
               DISPLAY "SAFE"
           END-IF.
           IF 1 = 1 OR WS-PROBE = 1
               DISPLAY WS-PROBE
           END-IF.
           STOP RUN.
