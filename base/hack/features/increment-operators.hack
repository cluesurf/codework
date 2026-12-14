<<__EntryPoint>>
function main(): void {
  $counter = 5;
  $before = $counter++;
  $after = ++$counter;
  echo "before={$before}, after={$after}, counter={$counter}\n";
}
