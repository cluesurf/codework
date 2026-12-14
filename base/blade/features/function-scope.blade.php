@php
  function pickLabel(bool $flag): string {
    if ($flag) {
      $label = 'enabled';
    } else {
      $label = 'disabled';
    }
    return $label;
  }
@endphp

<p>{{ pickLabel(true) }}</p>
