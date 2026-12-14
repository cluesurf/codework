@php
  $items = [3, -1, 4, -2, 5];
  $sum = 0;
@endphp

@foreach ($items as $item)
  @continue($item < 0)
  @php($sum += $item)
@endforeach

<p>Positive sum: {{ $sum }}</p>
