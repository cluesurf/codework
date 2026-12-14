@php
  $probeCount = 0;
  $safeDivides = fn (int $divisor, int $dividend): bool =>
    $divisor !== 0 && ($dividend % $divisor === 0);
  $probeSideEffect = function () use (&$probeCount): bool {
    $probeCount++;
    return true;
  };
  $divisible = $safeDivides(0, 10);
  $skipped = true || $probeSideEffect();
@endphp

<p>Divisible: {{ $divisible ? 'true' : 'false' }}, Probes: {{ $probeCount }}</p>
