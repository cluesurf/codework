use namespace HH\Lib\C;

function uniqueTagCount(): int {
  $tags = keyset['red', 'blue', 'red', 'green'];
  return C\count($tags);
}

<<__EntryPoint>>
function main(): void {
  echo uniqueTagCount() . "\n";
}
