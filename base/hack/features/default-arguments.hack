function greet(string $name, string $punctuation = '!'): string {
  return "Hello, {$name}{$punctuation}";
}

<<__EntryPoint>>
function main(): void {
  echo greet('Ada') . "\n";
  echo greet('Ada', '?') . "\n";
}
