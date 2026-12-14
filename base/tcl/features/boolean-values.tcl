set isReady true
set hasError false
puts [expr {$isReady && !$hasError}]
puts [expr {!$isReady || $hasError}]
puts "intIsBool=[string is boolean -strict 1]"
