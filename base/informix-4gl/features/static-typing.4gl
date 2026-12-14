MAIN
  DEFINE total INTEGER
  LET total = lineTotal(15, 3)
  DISPLAY total
END MAIN

FUNCTION lineTotal(unitPrice, quantity)
  DEFINE unitPrice INTEGER
  DEFINE quantity INTEGER
  DEFINE result INTEGER
  LET result = unitPrice * quantity
  RETURN result
END FUNCTION
