       IDENTIFICATION DIVISION.
       PROGRAM-ID. GOTO-CLEANUP.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-OK1    PIC 9 VALUE 1.
       01 WS-OK2    PIC 9 VALUE 0.
       01 WS-STATUS PIC X(7) VALUE "RUNNING".
       PROCEDURE DIVISION.
           IF WS-OK1 = 0
               GO TO CLEANUP
           END-IF.
           IF WS-OK2 = 0
               GO TO CLEANUP
           END-IF.
           MOVE "SUCCESS" TO WS-STATUS.
       CLEANUP.
           DISPLAY "CLEANED: " WS-STATUS.
           STOP RUN.
