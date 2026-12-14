use namespace HH\Lib\Str;

function filterByType<
  <<__Enforceable>> reify T,
>(vec<mixed> $items): vec<T> {
  $matched = vec[];
  foreach ($items as $item) {
    if ($item is T) {
      $matched[] = $item;
    }
  }
  return $matched;
}

<<__EntryPoint>>
function main(): void {
  $mixed = vec[1, 'red', 2, 'blue'];
  echo Str\join(filterByType<string>($mixed), ', ') . "\n";
  echo Str\join(filterByType<int>($mixed), ', ') . "\n";
}
