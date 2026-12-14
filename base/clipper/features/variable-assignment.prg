FUNCTION ComputeScore()
   LOCAL nScore := 10
   nScore := nScore + 15
   nScore := 40
   RETURN nScore

PROCEDURE Main()
   ? ComputeScore() // 40
   RETURN
