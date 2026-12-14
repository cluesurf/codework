       IDENTIFICATION DIVISION.
       PROGRAM-ID. EXPONENT-DEMO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CHAIN PIC S9(6).
       01 WS-RIGHT PIC S9(6).
       01 WS-NEG   PIC S9(6).
       PROCEDURE DIVISION.
           COMPUTE WS-CHAIN = 2 ** 3 ** 2.
           COMPUTE WS-RIGHT = 2 ** (3 ** 2).
           COMPUTE WS-NEG = -2 ** 2.
           DISPLAY WS-CHAIN " " WS-RIGHT " " WS-NEG.
           STOP RUN.
