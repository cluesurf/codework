final class SideEffectProbe {
  public int $probeCount = 0;

  public function probeSideEffect(): bool {
    $this->probeCount += 1;
    return true;
  }
}

function safeDivides(int $divisor, int $dividend): bool {
  return $divisor !== 0 && ($dividend % $divisor === 0);
}

<<__EntryPoint>>
function main(): void {
  $probe = new SideEffectProbe();
  $divides = safeDivides(0, 10);
  $shortCircuited = true || $probe->probeSideEffect();
  echo ($divides ? 'true' : 'false') . "\n";
  echo ($shortCircuited ? 'true' : 'false') . ", probes={$probe->probeCount}\n";
}
