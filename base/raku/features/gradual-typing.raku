sub loadRaw($flag) {
    $flag ?? 21 !! 'bad'
}

sub doubleCount(Int:D $n --> Int:D) {
    $n * 2
}

say doubleCount(loadRaw(True));
try {
    doubleCount(loadRaw(False));
    CATCH {
        when X::TypeCheck { say 'contract error' }
    }
}
