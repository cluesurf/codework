* IBM Z hardware Packed Decimal: exact base-10 arithmetic
DECDEMO  CSECT
         ZAP   SUM,TENTH       0.1 (scaled x10)
         AP    SUM,TWOTENTH    0.1 + 0.2 = 0.3
         CP    SUM,THREETEN    Exact equality (CC = 0)
         ZAP   PROD,PRICE      19.99 (scaled x100)
         MP    PROD,QTY        19.99 * 3 = 59.97
         BR    14
TENTH    DC    PL2'1'
TWOTENTH DC    PL2'2'
THREETEN DC    PL2'3'
SUM      DS    PL2
PRICE    DC    PL3'1999'
QTY      DC    PL1'3'
PROD     DS    PL4
         END
