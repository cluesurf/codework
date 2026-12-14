// Run with HHVM's tracing JIT enabled: hhvm -vEval.Jit=true sum-step.hack
function sum_step(int $limit): int {
  $total = 0;
  for ($value = 1; $value <= $limit; $value++) {
    $total += $value;
  }
  return $total;
}

function jit_tier_report(): string {
  $enabled = (string)\ini_get('hhvm.jit');
  return $enabled === '1'
    ? 'compiled to native code after warmup'
    : 'bytecode interpreter (enable Eval.Jit=true)';
}

<<__EntryPoint>>
function main(): void {
  echo sum_step(100000) . "\n";
  echo jit_tier_report() . "\n";
}
