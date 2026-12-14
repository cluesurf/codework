; Full-line comment: return twice the numeric argument N.
DOUBLEVALUE(N)
 ; Multiply the numeric argument by two and return the product.
 QUIT N*2 ; multiply input by 2 and return the result

MAIN
 WRITE $$DOUBLEVALUE(6),! ; 12
 WRITE $$DOUBLEVALUE(-3),! ; -6
 QUIT
