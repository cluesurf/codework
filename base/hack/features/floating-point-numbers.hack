use namespace HH\Lib\Str;

function circleArea(float $radius): float {
  return 3.141592653589793 * $radius * $radius;
}

<<__EntryPoint>>
function main(): void {
  $area = circleArea(2.5);
  $overflow = 1e308 * 10.0;
  $indeterminate = INF - INF;
  echo Str\format('%.15f', $area) . "\n";
  echo (\is_infinite($overflow) ? 'Infinity' : 'finite') . "\n";
  echo (\is_nan($indeterminate) && $indeterminate !== $indeterminate ? 'true' : 'false') . "\n";
}
