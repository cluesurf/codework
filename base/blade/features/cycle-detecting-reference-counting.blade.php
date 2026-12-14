@php
  $a = new stdClass();
  $b = new stdClass();
  $a->next = $b;
  $b->next = $a;
  unset($a, $b);
  $reclaimed = gc_collect_cycles();
@endphp

<p>Reclaimed cycle nodes: {{ $reclaimed }}</p>
