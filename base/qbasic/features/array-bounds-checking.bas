DIM nums(0 TO 2) AS INTEGER
nums(0) = 10: nums(1) = 20: nums(2) = 30
ON ERROR GOTO OutOfBounds
PRINT nums(2)
PRINT nums(5)
END

OutOfBounds:
  PRINT "subscript out of range (ERR="; ERR; ")"
  RESUME NEXT
