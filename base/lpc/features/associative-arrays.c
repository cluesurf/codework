int update_scores() {
  mapping scores = ([
    "ada": 95,
    "lin": 88,
    "sam": 91,
  ]);
  scores["lin"] = 92;
  return scores["lin"];
}
