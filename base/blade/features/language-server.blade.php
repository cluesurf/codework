{{-- Laravel Blade LSP provides hover types and go-to-definition --}}
@php
  function greet(string $name): string {
    return "Hello, {$name}!";
  }
@endphp

<p>{{ greet('Ada') }}</p>
