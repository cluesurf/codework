use namespace HH\Lib\Str;

function measure(arraykey $value): int {
  if ($value is string) {
    return Str\length($value);
  }
  return $value;
}

<<__EntryPoint>>
function main(): void {
  echo measure('ada') . "\n";
  echo measure(42) . "\n";
}
