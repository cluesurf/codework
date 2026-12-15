source [file join [file dirname [info script]] code.tcl]

set file_path ""
set iterations 1
set saw_path 0
set index 0
while {$index < [llength $argv]} {
    set arg [lindex $argv $index]
    if {$arg eq "--iterations" && $index + 1 < [llength $argv]} {
        set iterations [expr {int([lindex $argv [expr {$index + 1}]])}]
        if {$iterations < 1} {
            set iterations 1
        }
        incr index 2
    } elseif {!$saw_path} {
        set file_path $arg
        set saw_path 1
        incr index
    } else {
        incr index
    }
}

set output ""
for {set k 0} {$k < $iterations} {incr k} {
    set output [multiply_matrices_file $file_path]
}
puts $output
