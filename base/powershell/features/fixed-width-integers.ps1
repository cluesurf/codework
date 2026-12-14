[sbyte]$small = 127
[uint16]$port = 65535
[int64]$counter = 1000000000000

[System.Runtime.InteropServices.Marshal]::SizeOf($small)
[System.Runtime.InteropServices.Marshal]::SizeOf($port)
[System.Runtime.InteropServices.Marshal]::SizeOf($counter)
"$small, $port, $counter"
