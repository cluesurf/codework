source [file join [file dirname [info script]] code.tcl]

set depth 14
set iterations 1
set saw_depth 0
set index 0
while {$index < [llength $argv]} {
    set arg [lindex $argv $index]
    if {$arg eq "--iterations" && $index + 1 < [llength $argv]} {
        set iterations [expr {int([lindex $argv [expr {$index + 1}]])}]
        if {$iterations < 1} {
            set iterations 1
        }
        incr index 2
    } elseif {!$saw_depth} {
        set depth [expr {int($arg)}]
        set saw_depth 1
        incr index
    } else {
        incr index
    }
}

set output ""
for {set k 0} {$k < $iterations} {incr k} {
    set output [run_binary_trees $depth]
}
puts $output
