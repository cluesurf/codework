import std/tables

proc lookupUpdatedScore(name: string): int =
  var scores = {"ada": 95, "lin": 88, "sam": 91}.toTable
  scores["lin"] = 92
  scores[name]

echo lookupUpdatedScore("lin")
echo lookupUpdatedScore("ada")
