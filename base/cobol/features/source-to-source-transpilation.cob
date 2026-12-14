      *> Transpile COBOL to C source: cobc -C greet.cob
       IDENTIFICATION DIVISION.
       FUNCTION-ID. GREET.
       DATA DIVISION.
       LINKAGE SECTION.
       01 L-NAME PIC X(16).
       01 L-OUT  PIC X(32).
       PROCEDURE DIVISION USING L-NAME RETURNING L-OUT.
           MOVE "Hello, " & FUNCTION TRIM(L-NAME) & "!" TO L-OUT.
           GOBACK.
       END FUNCTION GREET.
