PROCEDURE Main()
   LOCAL nTemp := 22
   LOCAL cTier := IIf( nTemp >= 30, "hot", ;
                  IIf( nTemp >= 15, "mild", "cold" ) )

   ? cTier // "mild"
   RETURN
