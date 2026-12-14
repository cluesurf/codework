function concatThree(string $first, string $middle, string $last): string {
  return $first . $middle . $last;
}

<<__EntryPoint>>
function main(): void {
  $first = 'Ada';
  $last = 'Lovelace';
  $full_name = $first . ' ' . $last;
  echo $full_name . "\n";
  echo ('v' . '2') . "\n";
  echo concatThree('Ada', ' ', 'Lovelace') . "\n";
}
