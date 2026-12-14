function findCity(string $code): ?string {
  return $code === 'BKY' ? 'Berkeley' : null;
}

function cityOrUnknown(string $code): string {
  $city = findCity($code);
  return $city !== null ? $city : 'unknown';
}

<<__EntryPoint>>
function main(): void {
  echo cityOrUnknown('BKY') . "\n";
  echo cityOrUnknown('ZZZ') . "\n";
}
