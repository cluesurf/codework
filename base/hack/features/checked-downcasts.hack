use namespace HH\Lib\Str;

function stringLengthOrMinusOne(mixed $value): int {
  $text = $value ?as string;
  return $text !== null ? Str\length($text) : -1;
}

<<__EntryPoint>>
function main(): void {
  echo stringLengthOrMinusOne('hello') . "\n";
  echo stringLengthOrMinusOne(42) . "\n";
}
