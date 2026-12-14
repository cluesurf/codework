var log = []

fn run-with-cleanup {|should-fail|
    try {
        set log = (conj $log open)
        if $should-fail {
            fail "boom"
        }
    } finally {
        set log = (conj $log closed)
    }
}

try { run-with-cleanup $true } catch _ { }
run-with-cleanup $false
put $log
