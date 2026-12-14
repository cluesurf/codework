<<__EntryPoint>>
function main(): void {
  $binary = 0b101010;
  $octal = 052;
  $hex = 0x2A;
  $allEqual = $binary === 42 && $octal === 42 && $hex === 42;
  echo "{$binary}, {$octal}, {$hex}, " . ($allEqual ? 'true' : 'false') . "\n";
}
