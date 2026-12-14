@php
  $addOne = fn (int $n): int => $n + 1;
  $square = fn (int $n): int => $n * $n;
  $ops = [$addOne, $square];
  $value = 3;
  foreach ($ops as $fn) {
    $value = $fn($value);
  }
@endphp

<p>Result: {{ $value }}</p>
