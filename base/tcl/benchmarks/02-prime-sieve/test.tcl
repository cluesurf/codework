source [file join [file dirname [info script]] code.tcl]

set limit 1000000
set iterations 1
set saw_limit 0
set index 0
while {$index < [llength $argv]} {
    set arg [lindex $argv $index]
    if {$arg eq "--iterations" && $index + 1 < [llength $argv]} {
        set iterations [expr {int([lindex $argv [expr {$index + 1}]])}]
        if {$iterations < 1} {
            set iterations 1
        }
        incr index 2
    } elseif {!$saw_limit} {
        set limit [expr {int($arg)}]
        set saw_limit 1
        incr index
    } else {
        incr index
    }
}

set result [list 0 0 0]
for {set k 0} {$k < $iterations} {incr k} {
    set result [sieve_primes $limit]
}
puts "[lindex $result 0] [lindex $result 1] [lindex $result 2]"
