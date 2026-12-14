@php($sum = 0)

@for ($i = 1; $i <= 5; $i++)
  @php($sum += $i * $i)
@endfor

<p>Sum of squares: {{ $sum }}</p>
