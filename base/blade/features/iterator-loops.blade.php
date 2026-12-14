@php
  $words = ['ant', 'bear', 'cat'];
  $totalLength = 0;
@endphp

@foreach ($words as $word)
  @php($totalLength += strlen($word))
@endforeach

<p>Total length: {{ $totalLength }}</p>
