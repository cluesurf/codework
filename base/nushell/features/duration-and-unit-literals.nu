let timeout: duration = 2min + 30sec
let total_milliseconds = (($timeout | into int) // 1_000_000)
let total_seconds = (($timeout | into int) // 1_000_000_000)

print $timeout
print $total_milliseconds
print $total_seconds
