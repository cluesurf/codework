use namespace HH\Lib\Str;

function record_sign(int $n, inout vec<string> $log): void {
  if ($n > 0) {
    $log[] = 'pos';
  } else if ($n === 0) {
    $log[] = 'zero';
  } else {
    $log[] = 'neg';
  }
}

<<__EntryPoint>>
function main(): void {
  $log = vec[];
  record_sign(4, inout $log);
  record_sign(0, inout $log);
  record_sign(-9, inout $log);
  echo Str\join($log, ', ') . "\n";
}
