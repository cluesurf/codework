@php
  $classifySign = function (int $n): string {
    if ($n > 0):
      return 'positive';
    elseif ($n < 0):
      return 'negative';
    else:
      return 'zero';
    endif;
  };
@endphp

@if ($n > 0)
  <p>{{ $classifySign($n) }}</p>
@elseif ($n < 0)
  <p>{{ $classifySign($n) }}</p>
@else
  <p>{{ $classifySign($n) }}</p>
@endif
