package require Thread

set t1 [thread::create -joinable]
set t2 [thread::create -joinable]
set s1 [thread::send $t1 {set s 0; foreach v {1 2 3} {incr s $v}; set s}]
set s2 [thread::send $t2 {set s 0; foreach v {4 5 6} {incr s $v}; set s}]
thread::release $t1
thread::release $t2
thread::join $t1
thread::join $t2
puts [expr {$s1 + $s2}]
