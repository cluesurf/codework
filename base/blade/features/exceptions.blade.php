@php
  function parsePositive(string $text): int {
    $value = (int) $text;
    if ($value <= 0) {
      throw new InvalidArgumentException('Expected positive integer');
    }
    return $value;
  }
  $safeParse = function (string $text): int {
    try {
      return parsePositive($text);
    } catch (InvalidArgumentException) {
      return 0;
    }
  };
@endphp

<p>{{ $safeParse('-4') }} / {{ $safeParse('12') }}</p>
