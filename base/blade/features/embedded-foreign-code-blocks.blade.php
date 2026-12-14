@php
  function addFast(int $a, int $b): int {
    return $a + $b;
  }
  $result = addFast(4, 9);
@endphp

<p data-result="{{ $result }}">Sum: {{ $result }}</p>
