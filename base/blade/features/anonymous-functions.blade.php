@php
  $makeAdder = fn (int $step) => fn (int $value): int => $value + $step;
  $addFive = $makeAdder(5);
@endphp

<p>Result: {{ $addFive(7) }}</p>
