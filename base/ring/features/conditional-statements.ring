func record_sign(n, log)
    if n > 0
        add(log, "pos")
    elseif n = 0
        add(log, "zero")
    else
        add(log, "neg")
    ok

log = []
record_sign(5, log)
record_sign(0, log)
record_sign(-2, log)
see log
