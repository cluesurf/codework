source [file join [file dirname [info script]] code.tcl]

set iterations 1
set index 0
while {$index < [llength $argv]} {
    if {[lindex $argv $index] eq "--iterations" && $index + 1 < [llength $argv]} {
        set iterations [expr {int([lindex $argv [expr {$index + 1}]])}]
        if {$iterations < 1} {
            set iterations 1
        }
        incr index 2
    } else {
        incr index
    }
}

set message ""
for {set k 0} {$k < $iterations} {incr k} {
    set message [greet]
}
puts $message
