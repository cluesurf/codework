type Int8   = Integer[-128, 127]
type UInt16 = Integer[0, 65535]
type Int64  = Integer[-9223372036854775808, 9223372036854775807]

Int8   $small   = 127
UInt16 $port    = 65535
Int64  $counter = 1000000000000

$byte_sizes = { 'Int8' => 1, 'UInt16' => 2, 'Int64' => 8 }
notice("${small}, ${port}, ${counter}: ${byte_sizes}")
