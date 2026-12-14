// String-keyed map type modeling associative score tables
const map<string, i32> SCORES = {
  "ada": 95,
  "lin": 92,
  "sam": 91,
}

service Scoreboard {
  i32 getScore(1: required map<string, i32> scores, 2: required string player),
}
