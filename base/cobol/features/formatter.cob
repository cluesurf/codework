      *> Canonical COBOL formatting (Area A col 8, Area B col 12)
      *> produced deterministically by the COBOL formatter.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. GREET-FMT.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME PIC X(3) VALUE "Ada".
       PROCEDURE DIVISION.
           DISPLAY "Hello, " WS-NAME "!".
           STOP RUN.
