use namespace HH\Lib\Str;

function parsePositive(string $text): int {
  $parsed = Str\to_int($text);
  if ($parsed === null || $parsed <= 0) {
    throw new InvalidArgumentException("expected positive integer, got {$text}");
  }
  return $parsed;
}

function safePositive(string $text): int {
  try {
    return parsePositive($text);
  } catch (InvalidArgumentException $_) {
    return 0;
  }
}

<<__EntryPoint>>
function main(): void {
  echo safePositive('12') . "\n";
  echo safePositive('-4') . "\n";
}
