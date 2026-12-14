use namespace HH\Lib\C;

function joinTwo(
  string $first,
  string $second,
): string {
  return $first . '-' . $second;
}

<<__EntryPoint>>
function main(): void {
  $colors = vec[
    'red',
    'green',
    'blue',
  ];
  echo C\count($colors) . "\n";
  echo joinTwo('red', 'blue',) . "\n";
}
