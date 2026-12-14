@php
  function connect(string $host, int $port, bool $tls): string {
    $scheme = $tls ? 'https' : 'http';
    return "{$scheme}://{$host}:{$port}";
  }
  $url = connect(tls: true, port: 443, host: 'example.com');
@endphp

<p>{{ $url }}</p>
