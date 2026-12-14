<<__EntryPoint>>
function main(): void {
  $leftShift = 3 << 2;
  $arithRight = -16 >> 2;
  $logicalRight32 = (-16 & 0xFFFFFFFF) >> 2;
  echo "left={$leftShift}, arith={$arithRight}, logical32={$logicalRight32}\n";
}
