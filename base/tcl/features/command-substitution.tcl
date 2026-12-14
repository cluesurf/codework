set captured [exec echo hello]
set greeting "Message: $captured"
puts $greeting
