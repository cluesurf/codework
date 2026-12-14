@php
  $city = $user?->profile?->city ?? 'unknown';
@endphp

<p>City: {{ $city }}</p>
