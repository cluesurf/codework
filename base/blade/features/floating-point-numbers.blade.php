@php
  $circleArea = fn (float $radius): float => 3.141592653589793 * $radius * $radius;
  $area = $circleArea(2.5);
  $posInf = fdiv(1.0, 0.0);
  $nan = fdiv(0.0, 0.0);
@endphp

<p>Area: {{ $area }}, Inf: {{ is_infinite($posInf) ? 'Infinity' : 'finite' }}, NaN != NaN: {{ $nan != $nan ? 'true' : 'false' }}</p>
