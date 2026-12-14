@php
  $slot = 10;
  $sum = $slot + 5;
  $slot = 'ten';
  $length = strlen($slot);
@endphp

<p>Sum: {{ $sum }}, Length: {{ $length }}</p>
