@php
  $primes = [2, 3, 5, 7, 11];
  $summary = [count($primes), $primes[0], $primes[count($primes) - 1]];
@endphp

<p>({{ implode(', ', $summary) }})</p>
