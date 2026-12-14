       IDENTIFICATION DIVISION.
       PROGRAM-ID. RECORD-SIGN.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-N   PIC S9(4) VALUE -5.
       01 WS-LOG PIC X(4).
       PROCEDURE DIVISION.
           IF WS-N > 0
               MOVE "pos" TO WS-LOG
           ELSE IF WS-N = 0
               MOVE "zero" TO WS-LOG
           ELSE
               MOVE "neg" TO WS-LOG
           END-IF.
           DISPLAY WS-LOG.
           STOP RUN.
