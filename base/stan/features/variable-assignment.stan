functions {
  int update_score() {
    int score = 10;
    score = score + 15; // 25
    score = 40;         // 40
    return score;
  }
}

generated quantities {
  int final_score = update_score(); // 40
}
