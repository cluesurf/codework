FUNCTION SumContinued()
   LOCAL nTotal := 10 + ;
                   20 + ;
                   30
   RETURN nTotal

PROCEDURE Main()
   ? SumContinued() // 60
   RETURN
