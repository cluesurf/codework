proc compare_word_entries {left right} {
    set c_left [lindex $left 1]
    set c_right [lindex $right 1]
    if {$c_left > $c_right} {
        return -1
    }
    if {$c_left < $c_right} {
        return 1
    }
    return [string compare [lindex $left 0] [lindex $right 0]]
}

proc word_frequency_file {file_path top_count} {
    set channel [open $file_path r]
    fconfigure $channel -translation binary
    set content [read $channel]
    close $channel

    set lower [string tolower $content]
    set words [regexp -all -inline {[a-z]+} $lower]
    array set counts {}
    set total 0
    foreach word $words {
        incr counts($word)
        incr total
    }

    set entries [list]
    foreach {word count} [array get counts] {
        lappend entries [list $word $count]
    }
    set sorted [lsort -command compare_word_entries $entries]
    set unique_count [llength $sorted]
    set limit $top_count
    if {$limit > $unique_count} {
        set limit $unique_count
    }
    if {$limit < 0} {
        set limit 0
    }

    set lines [list]
    for {set i 0} {$i < $limit} {incr i} {
        set pair [lindex $sorted $i]
        lappend lines "[lindex $pair 0] [lindex $pair 1]"
    }
    lappend lines "total $total unique $unique_count"
    return [join $lines "\n"]
}
