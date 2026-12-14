@php
  $nickname = null;
  $display_name = fn (?string $name): string =>
    $name === null ? 'guest' : $name;
@endphp

<p>Absent: {{ $display_name($nickname) }}</p>
<p>Empty: {{ $display_name('') }}</p>
