function requireBool(bool $flag): bool {
  return $flag;
}

<<__EntryPoint>>
function main(): void {
  $isReady = true;
  $hasError = false;
  $canProceed = requireBool($isReady && !$hasError);
  $blocked = requireBool(!$isReady || $hasError);
  $strictType = $isReady is bool;
  // Passing requireBool(1) is rejected statically because int is not bool.
  echo ($canProceed ? 'true' : 'false') . ', ' . ($blocked ? 'true' : 'false') . ', ' . ($strictType ? 'true' : 'false') . "\n";
}
