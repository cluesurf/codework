DECLARE FUNCTION LineTotal& (unitPrice AS INTEGER, quantity AS INTEGER)
PRINT LineTotal&(15, 3)
END

FUNCTION LineTotal& (unitPrice AS INTEGER, quantity AS INTEGER)
  LineTotal& = CLNG(unitPrice) * CLNG(quantity)
END FUNCTION
