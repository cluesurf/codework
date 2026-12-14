use namespace HH\Lib\{C, Str};

<<__EntryPoint>>
function main(): void {
  $address = 'Line 1
Line 2';
  $lines = Str\split($address, "\n");
  echo C\count($lines) . "\n";
  echo $address . "\n";
}
