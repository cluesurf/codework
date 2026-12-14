@php
  $ports = [
    'http' => 80,
    'https' => 443,
    'ssh' => 22,
  ];
@endphp

<p>HTTPS port: {{ $ports['https'] }}</p>
