       IDENTIFICATION DIVISION.
       FUNCTION-ID. GRADE.
       DATA DIVISION.
       LINKAGE SECTION.
       01 L-SCORE PIC 9(3).
       01 L-GRADE PIC X(1).
       PROCEDURE DIVISION USING L-SCORE RETURNING L-GRADE.
           EVALUATE L-SCORE
               WHEN 90 THRU 100
                   MOVE "A" TO L-GRADE
               WHEN 80 THRU 89
                   MOVE "B" TO L-GRADE
               WHEN 0 THRU 79
                   MOVE "C" TO L-GRADE
           END-EVALUATE.
           GOBACK.
       END FUNCTION GRADE.
