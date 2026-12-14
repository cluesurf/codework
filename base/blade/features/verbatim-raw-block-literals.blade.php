@php
  $snippet = <<<'JSON'
  {
    "path": "C:\\bin\\app"
  }
  JSON;
@endphp

@verbatim
<pre>{"path": "C:\\bin\\app"}</pre>
@endverbatim
<pre>{{ $snippet }}</pre>
