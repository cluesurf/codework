proc runWithCleanup {shouldFail logVar} {
    upvar 1 $logVar log
    try {
        lappend log "open"
        if {$shouldFail} {
            error "boom"
        }
    } finally {
        lappend log "closed"
    }
}

set log {}
catch {runWithCleanup 1 log}
puts $log
