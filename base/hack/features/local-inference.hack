use namespace HH\Lib\C;

function summarize(): int {
  $count = 42;
  $scores = vec[1.5, 2.5];
  return $count + C\count($scores);
}

<<__EntryPoint>>
function main(): void {
  echo summarize() . "\n";
}
