{{-- Transpiled by BladeCompiler into plain executable PHP --}}
@php
  function greet(string $name): string {
    return "Hello, {$name}!";
  }
@endphp

<p>{{ greet('Ada') }}</p>
