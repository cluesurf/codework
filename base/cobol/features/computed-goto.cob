       IDENTIFICATION DIVISION.
       PROGRAM-ID. COMPUTED-GOTO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-OPCODE PIC 9 VALUE 2.
       01 WS-NAME   PIC X(3).
       PROCEDURE DIVISION.
           GO TO L1 L2 L3 DEPENDING ON WS-OPCODE.
       L1.
           MOVE "add" TO WS-NAME
           GO TO DONE.
       L2.
           MOVE "sub" TO WS-NAME
           GO TO DONE.
       L3.
           MOVE "mul" TO WS-NAME.
       DONE.
           DISPLAY WS-NAME.
           STOP RUN.
