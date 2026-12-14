@php
  $log = [];
@endphp

@if ($n > 0)
  @php($log[] = 'pos')
@elseif ($n === 0)
  @php($log[] = 'zero')
@else
  @php($log[] = 'neg')
@endif

<p>{{ implode(', ', $log) }}</p>
