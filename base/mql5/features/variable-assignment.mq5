int RunScoreUpdates() {
   int score = 10;
   score = score + 15;
   score = 40;
   return score;
}

void OnStart() {
   Print(RunScoreUpdates());
}
