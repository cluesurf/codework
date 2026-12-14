use namespace HH\Lib\Str;

function findNick(int $id): ?string {
  return $id === 1 ? 'ada' : null;
}

function nickLength(int $id): int {
  $nick = findNick($id);
  if ($nick === null) {
    return 0;
  }
  return Str\length($nick);
}

<<__EntryPoint>>
function main(): void {
  echo nickLength(1) . "\n";
  echo nickLength(9) . "\n";
}
