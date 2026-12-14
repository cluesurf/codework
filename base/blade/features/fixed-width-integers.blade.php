@php
  $small = pack('c', 127);
  $port = pack('v', 65535);
  $counter = pack('q', 1000000000000);
@endphp

<p>Int8: {{ strlen($small) }}B, UInt16: {{ strlen($port) }}B, Int64: {{ strlen($counter) }}B</p>
