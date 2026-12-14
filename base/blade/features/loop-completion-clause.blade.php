@php
  $nums = [3, 5, 7];
  $d = 2;
  $match = null;
@endphp

@forelse ($nums as $num)
  @if ($num % $d === 0)
    @php($match = $num)
    @break
  @endif
@empty
  <p>none</p>
@endforelse

<p>{{ $match ?? 'none' }}</p>
