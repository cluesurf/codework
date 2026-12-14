// Official Hack formatter: hackfmt --in-place greet.hack
// Rewrites spacing, line breaks, and indentation into canonical project style.
function greet(string $name): string {
  return "Hello, {$name}!";
}

<<__EntryPoint>>
function main(): void {
  echo greet('Ada') . "\n";
}
