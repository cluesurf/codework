sequence log = {}

procedure record_sign(integer n)
    if n > 0 then
        log = append(log, "pos")
    elsif n = 0 then
        log = append(log, "zero")
    else
        log = append(log, "neg")
    end if
end procedure

record_sign(5)
record_sign(0)
record_sign(-2)
printf(1, "%s %s %s\n", {log[1], log[2], log[3]})
