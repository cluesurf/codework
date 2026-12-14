function classify(int $temp): string {
  $tier = $temp >= 30 ? 'hot' : ($temp >= 15 ? 'mild' : 'cold');
  return $tier;
}

<<__EntryPoint>>
function main(): void {
  echo classify(32) . "\n";
  echo classify(20) . "\n";
  echo classify(5) . "\n";
}
