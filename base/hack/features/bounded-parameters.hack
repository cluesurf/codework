final class Token {}

function largest<T as arraykey>(T $first, T $second): T {
  if ($first is int && $second is int) {
    return $first >= $second ? $first : $second;
  }
  return (string)$first >= (string)$second ? $first : $second;
}

<<__EntryPoint>>
function main(): void {
  echo largest(7, 12) . "\n";
  echo largest('apple', 'pear') . "\n";
  // largest(new Token(), new Token()) is rejected: Token is not arraykey.
}
