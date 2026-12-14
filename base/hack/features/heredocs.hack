use namespace HH\Lib\{C, Str};

<<__EntryPoint>>
function main(): void {
  $sql = <<<SQL
SELECT id
FROM users
SQL;
  $lines = Str\split($sql, "\n");
  $hasMarker = Str\contains($sql, 'SQL');
  echo C\count($lines) . "\n";
  echo ($hasMarker ? 'true' : 'false') . "\n";
}
