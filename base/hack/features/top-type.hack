function describeAny(mixed $value): string {
  if ($value is int) {
    return (string)$value;
  }
  if ($value is string) {
    return $value;
  }
  if ($value is bool) {
    return $value ? 'true' : 'false';
  }
  return 'other';
}

<<__EntryPoint>>
function main(): void {
  echo describeAny(42) . "\n";
  echo describeAny('ok') . "\n";
  echo describeAny(true) . "\n";
}
