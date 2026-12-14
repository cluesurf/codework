DECLARE FUNCTION AddTenLocally% (amount AS INTEGER)
DIM price AS INTEGER
price = 50
' Extra parentheses around (price) force pass-by-value in QBasic
PRINT AddTenLocally%((price)); price
END

FUNCTION AddTenLocally% (amount AS INTEGER)
  amount = amount + 10
  AddTenLocally% = amount
END FUNCTION
