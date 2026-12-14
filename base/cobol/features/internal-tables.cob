       IDENTIFICATION DIVISION.
       PROGRAM-ID. INTERNAL-TABLE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 ORDER-TABLE.
          05 ORD-ROW OCCURS 3 TIMES
             ASCENDING KEY IS ORD-ID
             INDEXED BY ORD-IDX.
             10 ORD-ID       PIC 9(3).
             10 ORD-CUSTOMER PIC X(8).
             10 ORD-AMOUNT   PIC 9(5)V99.
       PROCEDURE DIVISION.
           MOVE "001Maya    0012000" TO ORD-ROW(1).
           MOVE "002Liam    0008500" TO ORD-ROW(2).
           MOVE "003Maya    0024000" TO ORD-ROW(3).
           PERFORM VARYING ORD-IDX FROM 1 BY 1 UNTIL ORD-IDX > 3
               IF ORD-CUSTOMER(ORD-IDX) = "Maya"
                   DISPLAY ORD-ID(ORD-IDX) " " ORD-AMOUNT(ORD-IDX)
               END-IF
           END-PERFORM.
           STOP RUN.
