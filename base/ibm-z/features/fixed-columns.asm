* Fixed-column IBM Z HLASM: col 1 comment/label, col 10 opcode, col 16 operands
FIXEDCOL CSECT
L10      LA    2,42
         ST    2,TOTAL
         L     15,TOTAL
         BR    14
TOTAL    DS    F
         END
