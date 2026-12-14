use namespace HH\Lib\C;

// Hack marks every variable binding with a leading $ sigil, distinct from
// constants, functions, and types, paired with vec and dict value containers.
function summarizeSigils(): int {
  $count = 2;
  $scores = vec[10, 20];
  $meta = dict['active' => 1];

  return $meta['active'] === 1 ? $count + C\count($scores) : 0;
}

<<__EntryPoint>>
function main(): void {
  echo summarizeSigils() . "\n";
}
