use namespace HH\Lib\Str;

<<__EntryPoint>>
function main(): void {
  $original = vec[10, 20, 30];
  // Assigning a Hack value vec shares backing storage with zero allocation.
  $copy = $original;
  // Mutating $copy clones the backing buffer lazily on write.
  $copy[0] = 99;

  echo Str\join($original, ', ') . "\n";
  echo Str\join($copy, ', ') . "\n";
}
