source [file join [file dirname [info script]] code.tcl]

set file_path ""
set top_count 10
set iterations 1
set pos_index 0
set index 0
while {$index < [llength $argv]} {
    set arg [lindex $argv $index]
    if {$arg eq "--iterations" && $index + 1 < [llength $argv]} {
        set iterations [expr {int([lindex $argv [expr {$index + 1}]])}]
        if {$iterations < 1} {
            set iterations 1
        }
        incr index 2
    } else {
        incr pos_index
        if {$pos_index == 1} {
            set file_path $arg
        } elseif {$pos_index == 2} {
            set top_count [expr {int($arg)}]
        }
        incr index
    }
}

set output ""
for {set k 0} {$k < $iterations} {incr k} {
    set output [word_frequency_file $file_path $top_count]
}
puts $output
