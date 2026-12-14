@php
  $formatStatus = fn (string $name, int $unreadCount): string =>
    "Hello, {$name} ({$unreadCount} unread)";
@endphp

<p>{{ $formatStatus('Ada', 3) }}</p>
