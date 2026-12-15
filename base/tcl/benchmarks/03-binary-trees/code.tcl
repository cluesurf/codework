proc make_tree {depth} {
    if {$depth <= 0} {
        return {}
    }
    set next [expr {$depth - 1}]
    return [list [make_tree $next] [make_tree $next]]
}

proc check_tree {node} {
    if {[llength $node] == 0} {
        return 1
    }
    return [expr {1 + [check_tree [lindex $node 0]] + [check_tree [lindex $node 1]]}]
}

proc run_binary_trees {requested_depth} {
    set min_depth 4
    set max_depth [expr {$requested_depth < $min_depth + 2 ? $min_depth + 2 : $requested_depth}]
    set stretch_depth [expr {$max_depth + 1}]
    set lines [list]

    set stretch_tree [make_tree $stretch_depth]
    lappend lines "stretch tree of depth $stretch_depth\t check: [check_tree $stretch_tree]"
    unset stretch_tree

    set long_lived [make_tree $max_depth]
    for {set depth $min_depth} {$depth <= $max_depth} {incr depth 2} {
        set iterations [expr {1 << ($max_depth - $depth + $min_depth)}]
        set check 0
        for {set i 0} {$i < $iterations} {incr i} {
            incr check [check_tree [make_tree $depth]]
        }
        lappend lines "$iterations\t trees of depth $depth\t check: $check"
    }
    lappend lines "long lived tree of depth $max_depth\t check: [check_tree $long_lived]"
    return [join $lines "\n"]
}
