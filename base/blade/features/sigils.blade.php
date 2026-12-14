@php
  $count = 2;
  $scores = [10, 20];
  $meta = ['active' => 1];
  $total = $count + count($scores);
@endphp

<p>Total: {{ $total }} (active: {{ $meta['active'] }})</p>
