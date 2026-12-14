@php
  function greet(string $name, string $punctuation = '!'): string {
    return "Hello, {$name}{$punctuation}";
  }
@endphp

<p>{{ greet('Ada') }}</p>
<p>{{ greet('Ada', '?') }}</p>
