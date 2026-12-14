$maskA = 0b1100
$maskB = 0b1010

$andResult = $maskA -band $maskB
$orResult = $maskA -bor $maskB
$xorResult = $maskA -bxor $maskB
$notResult = (-bnot $maskA) -band 0b1111

"$andResult, $orResult, $xorResult, $notResult"
