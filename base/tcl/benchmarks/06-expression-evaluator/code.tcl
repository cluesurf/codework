proc is_identifier {token} {
    return [regexp {^[A-Za-z_][A-Za-z0-9_]*$} $token]
}

proc is_number_token {token} {
    return [regexp {^-?[0-9]+(\.[0-9]+)?$} $token]
}

proc is_finite_double {value} {
    if {[catch {expr {$value == $value && $value != Inf && $value != -Inf}} ok]} {
        return 0
    }
    return $ok
}

proc tokenize_sexp {line} {
    set padded [string map {"(" " ( " ")" " ) "} $line]
    return [regexp -all -inline {\S+} $padded]
}

proc parse_and_eval {tokens pos_var env} {
    upvar 1 $pos_var pos
    set length [llength $tokens]
    if {$pos >= $length} {
        return [list err syntax_error]
    }
    set token [lindex $tokens $pos]
    incr pos
    if {$token eq ")"} {
        return [list err syntax_error]
    }
    if {$token ne "("} {
        if {[is_number_token $token]} {
            return [list ok [expr {double($token)}]]
        }
        if {[is_identifier $token]} {
            if {[dict exists $env $token]} {
                return [list ok [dict get $env $token]]
            }
            return [list err unbound_variable]
        }
        return [list err syntax_error]
    }

    if {$pos >= $length} {
        return [list err syntax_error]
    }
    set head [lindex $tokens $pos]
    if {$head eq ")"} {
        return [list err syntax_error]
    }
    incr pos

    if {$head eq "let"} {
        if {$pos >= $length} {
            return [list err syntax_error]
        }
        set name [lindex $tokens $pos]
        incr pos
        if {![is_identifier $name]} {
            return [list err syntax_error]
        }
        set bound [parse_and_eval $tokens pos $env]
        if {[lindex $bound 0] ne "ok"} {
            return $bound
        }
        set child_env [dict replace $env $name [lindex $bound 1]]
        set body [parse_and_eval $tokens pos $child_env]
        if {[lindex $body 0] ne "ok"} {
            return $body
        }
        if {$pos >= $length || [lindex $tokens $pos] ne ")"} {
            return [list err syntax_error]
        }
        incr pos
        return $body
    }

    if {$head eq "call"} {
        if {$pos >= $length} {
            return [list err syntax_error]
        }
        set name [lindex $tokens $pos]
        incr pos
        if {![is_identifier $name]} {
            return [list err syntax_error]
        }
        set args [list]
        while {$pos < $length && [lindex $tokens $pos] ne ")"} {
            set arg_res [parse_and_eval $tokens pos $env]
            if {[lindex $arg_res 0] ne "ok"} {
                return $arg_res
            }
            lappend args [lindex $arg_res 1]
        }
        if {$pos >= $length} {
            return [list err syntax_error]
        }
        incr pos

        if {$name eq "abs"} {
            set expected 1
        } elseif {$name eq "min" || $name eq "max" || $name eq "pow"} {
            set expected 2
        } elseif {$name eq "clamp"} {
            set expected 3
        } else {
            return [list err unknown_function]
        }
        if {[llength $args] != $expected} {
            return [list err arity_mismatch]
        }

        if {$name eq "abs"} {
            set res [expr {abs([lindex $args 0])}]
        } elseif {$name eq "min"} {
            set a [lindex $args 0]
            set b [lindex $args 1]
            set res [expr {$a < $b ? $a : $b}]
        } elseif {$name eq "max"} {
            set a [lindex $args 0]
            set b [lindex $args 1]
            set res [expr {$a > $b ? $a : $b}]
        } elseif {$name eq "pow"} {
            set base [lindex $args 0]
            set exp [lindex $args 1]
            if {[catch {set res [expr {pow($base, $exp)}]}]} {
                return [list err division_by_zero]
            }
        } elseif {$name eq "clamp"} {
            set v [lindex $args 0]
            set lo [lindex $args 1]
            set hi [lindex $args 2]
            if {$v < $lo} { set v $lo }
            if {$v > $hi} { set v $hi }
            set res $v
        }
        if {![is_finite_double $res]} {
            return [list err division_by_zero]
        }
        return [list ok $res]
    }

    if {$head in [list "neg" "+" "-" "*" "/"]} {
        set args [list]
        while {$pos < $length && [lindex $tokens $pos] ne ")"} {
            set arg_res [parse_and_eval $tokens pos $env]
            if {[lindex $arg_res 0] ne "ok"} {
                return $arg_res
            }
            lappend args [lindex $arg_res 1]
        }
        if {$pos >= $length} {
            return [list err syntax_error]
        }
        incr pos

        if {$head eq "neg"} {
            if {[llength $args] != 1} {
                return [list err arity_mismatch]
            }
            return [list ok [expr {-[lindex $args 0]}]]
        }
        if {[llength $args] != 2} {
            return [list err arity_mismatch]
        }
        set lhs [lindex $args 0]
        set rhs [lindex $args 1]
        if {$head eq "+"} {
            set res [expr {$lhs + $rhs}]
        } elseif {$head eq "-"} {
            set res [expr {$lhs - $rhs}]
        } elseif {$head eq "*"} {
            set res [expr {$lhs * $rhs}]
        } else {
            if {$rhs == 0.0} {
                return [list err division_by_zero]
            }
            set res [expr {$lhs / $rhs}]
        }
        if {![is_finite_double $res]} {
            return [list err division_by_zero]
        }
        return [list ok $res]
    }

    return [list err syntax_error]
}

proc eval_expressions_file {file_path} {
    set channel [open $file_path r]
    set content [read $channel]
    close $channel

    set lines [list]
    foreach raw_line [split $content "\n"] {
        set trimmed [string trim $raw_line]
        if {$trimmed eq "" || [string index $trimmed 0] eq "#"} {
            continue
        }
        set tokens [tokenize_sexp $trimmed]
        set pos 0
        set result [parse_and_eval $tokens pos [dict create]]
        if {[lindex $result 0] eq "ok" && $pos != [llength $tokens]} {
            set result [list err syntax_error]
        }
        if {[lindex $result 0] eq "ok"} {
            set value [lindex $result 1]
            if {abs($value) < 1e-12} {
                set value 0.0
            }
            lappend lines [format "ok %.6f" $value]
        } else {
            lappend lines "error [lindex $result 1]"
        }
    }
    return [join $lines "\n"]
}
