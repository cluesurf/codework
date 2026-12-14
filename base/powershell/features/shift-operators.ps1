$leftShift = 3 -shl 2
$arithmeticRight = ([int32]-16) -shr 2
$unsignedBits = [BitConverter]::ToUInt32([BitConverter]::GetBytes([int32]-16), 0)
$logicalRight = $unsignedBits -shr 2

"$leftShift, $arithmeticRight, $logicalRight"
