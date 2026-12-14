FUNCTION ClassifyTemp( nTemp )
   LOCAL cTier := IIF( nTemp >= 30, "hot", ;
                  IIF( nTemp >= 15, "mild", "cold" ) )
   RETURN cTier
