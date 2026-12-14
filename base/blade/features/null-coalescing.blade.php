@php
  $explicitZero = 0;
  $absent = null;
  $first = $explicitZero ?? 30;
  $second = $absent ?? 30;
@endphp

<p>Zero: {{ $first }}, Default: {{ $second }}</p>
