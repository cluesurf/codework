       IDENTIFICATION DIVISION.
       FUNCTION-ID. CLASSIFY-SIGN.
       DATA DIVISION.
       LINKAGE SECTION.
       01 L-N      PIC S9(9) COMP-5.
       01 L-RESULT PIC X(8).
       PROCEDURE DIVISION USING L-N RETURNING L-RESULT.
           IF L-N > 0
               MOVE "positive" TO L-RESULT
           ELSE IF L-N < 0
               MOVE "negative" TO L-RESULT
           ELSE
               MOVE "zero" TO L-RESULT
           END-IF.
           GOBACK.
       END FUNCTION CLASSIFY-SIGN.
