       IDENTIFICATION DIVISION.
       FUNCTION-ID. PICK-LABEL.
       DATA DIVISION.
       LOCAL-STORAGE SECTION.
       01 WS-LABEL PIC X(8).
       LINKAGE SECTION.
       01 L-FLAG   PIC 9.
       01 L-OUT    PIC X(8).
       PROCEDURE DIVISION USING L-FLAG RETURNING L-OUT.
           IF L-FLAG = 1
               MOVE "enabled" TO WS-LABEL
           ELSE
               MOVE "disabled" TO WS-LABEL
           END-IF.
           MOVE WS-LABEL TO L-OUT.
           GOBACK.
       END FUNCTION PICK-LABEL.
