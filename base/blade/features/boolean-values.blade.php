@php
  $isReady = true;
  $hasError = false;
  $canStart = $isReady && !$hasError;
  $blocked = !$isReady || $hasError;
  $intIsBool = is_bool(1);
@endphp

<p>Start: {{ $canStart ? 'true' : 'false' }}, Blocked: {{ $blocked ? 'true' : 'false' }}, Strict: {{ $intIsBool ? 'true' : 'false' }}</p>
