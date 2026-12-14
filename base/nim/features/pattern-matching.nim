{.experimental: "caseStmtMacros".}
import fusion/matching

proc classifyScore(score: int): string =
  case score:
  of 100: "perfect"
  of 80..99: "strong"
  of 60..79: "passing"
  else: "retry"

echo classifyScore(100)
echo classifyScore(88)
echo classifyScore(65)
echo classifyScore(42)
