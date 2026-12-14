function pickLabel(bool $flag): ?string {
  if ($flag) {
    $label = 'ready';
  } else {
    $label = null;
  }
  // Hack local variables have function scope rather than block scope,
  // so $label assigned inside the if/else block remains accessible here.
  return $label;
}

<<__EntryPoint>>
function main(): void {
  echo (pickLabel(true) ?? 'null') . "\n";
  echo (pickLabel(false) ?? 'null') . "\n";
}
