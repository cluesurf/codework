use namespace HH\Lib\C;

function firstOrDefault<T>(vec<T> $items, T $fallback): T {
  return C\is_empty($items) ? $fallback : $items[0];
}

<<__EntryPoint>>
function main(): void {
  echo firstOrDefault(vec[10, 20], 0) . "\n";
  echo firstOrDefault(vec[], 'none') . "\n";
}
