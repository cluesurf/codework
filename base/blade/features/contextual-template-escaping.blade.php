@php
  $untrusted = '<script>alert(1)</script>';
  $rawHref = 'javascript:alert(1)';
  $safeHref = str_starts_with($rawHref, 'https://') ? $rawHref : '#blocked';
@endphp

<p>{{ $untrusted }}</p>
<a href="{{ $safeHref }}">Profile</a>
