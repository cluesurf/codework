@php
  $n = 1;
  $steps = 0;
@endphp

@while ($n > 1)
  @php
    $n = intdiv($n, 2);
    $steps++;
  @endphp
@endwhile

<p>Halvings: {{ $steps }}</p>
