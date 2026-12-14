@php
  $scores = ['ada' => 95, 'lin' => 88, 'sam' => 91];
  $scores['lin'] = 92;
@endphp

<p>Lin score: {{ $scores['lin'] }}</p>
