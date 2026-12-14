       IDENTIFICATION DIVISION.
       FUNCTION-ID. DOUBLE-VALUE.
       DATA DIVISION.
       LINKAGE SECTION.
       01 L-N   PIC S9(9) COMP-5.
       01 L-OUT PIC S9(9) COMP-5.
       PROCEDURE DIVISION USING L-N RETURNING L-OUT.
      *> Full-line comment above the computation.
           COMPUTE L-OUT = L-N * 2 *> Multiply input by 2.
           GOBACK.
       END FUNCTION DOUBLE-VALUE.
