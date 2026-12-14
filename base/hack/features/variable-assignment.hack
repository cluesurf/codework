function finalScore(): int {
  $score = 10;
  $score = $score + 15;
  $score = 40;
  return $score;
}

<<__EntryPoint>>
function main(): void {
  echo finalScore() . "\n";
}
