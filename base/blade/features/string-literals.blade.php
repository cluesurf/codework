@php
  $greeting = "Hello, \"world\"\n";
  $hasLf = str_ends_with($greeting, "\n");
@endphp

<pre>{{ $greeting }}</pre>
<p>Ends with LF: {{ $hasLf ? 'true' : 'false' }}</p>
