use namespace HH\Lib\Str;

function asDynamic(dynamic $value): dynamic {
  return $value;
}

function dynamicSequence(): vec<int> {
  $slot = asDynamic(10);
  $sum = (int)($slot + 5);
  $slot = asDynamic('ten');
  $length = Str\length($slot);
  return vec[$sum, $length];
}

<<__EntryPoint>>
function main(): void {
  $results = dynamicSequence();
  echo "{$results[0]}, {$results[1]}\n";
}
