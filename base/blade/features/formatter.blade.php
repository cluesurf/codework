{{-- Formatted deterministically with blade-formatter --}}
@php
  function greet(string $name): string {
    return "Hello, {$name}!";
  }
@endphp

<section>
  <p>{{ greet('Ada') }}</p>
</section>
