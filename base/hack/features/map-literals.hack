function lookupPort(string $service): int {
  $ports = dict[
    'http' => 80,
    'https' => 443,
    'ssh' => 22,
  ];
  return $ports[$service];
}

<<__EntryPoint>>
function main(): void {
  echo lookupPort('https') . "\n";
  echo lookupPort('ssh') . "\n";
}
