use namespace HH\Lib\C;

function inspectPrimes(): (int, int, int) {
  $primes = vec[2, 3, 5, 7, 11];
  return tuple(C\count($primes), $primes[0], $primes[C\count($primes) - 1]);
}

<<__EntryPoint>>
function main(): void {
  list($length, $first, $last) = inspectPrimes();
  echo "({$length}, {$first}, {$last})\n";
}
