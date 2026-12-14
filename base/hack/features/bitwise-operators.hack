<<__EntryPoint>>
function main(): void {
  $maskA = 0b1100;
  $maskB = 0b1010;
  $and = $maskA & $maskB;
  $or = $maskA | $maskB;
  $xor = $maskA ^ $maskB;
  $not4 = (~$maskA) & 0b1111;
  echo "and={$and}, or={$or}, xor={$xor}, not4={$not4}\n";
}
