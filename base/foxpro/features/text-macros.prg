#DEFINE MAX_EXPR "IIF((<<aExpr>>) > (<<bExpr>>), (<<aExpr>>), (<<bExpr>>))"

? evalMax("10", "25")    && 25
? evalMax("3 + 4", "6")  && 7

FUNCTION evalMax(aExpr, bExpr)
  LOCAL expanded
  expanded = TEXTMERGE(MAX_EXPR)
  RETURN &expanded
ENDFUNC
