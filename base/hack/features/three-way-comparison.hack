<<__EntryPoint>>
function main(): void {
  $less = 3 <=> 7;
  $equal = 5 <=> 5;
  $greater = 9 <=> 2;
  echo "{$less}, {$equal}, {$greater}\n";
}
