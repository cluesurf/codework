function process(integer ok1, integer ok2)
    sequence status = "started"
    integer cleaned = 0
    if not ok1 then
        status = "failed_1"
        goto "cleanup"
    end if
    if not ok2 then
        status = "failed_2"
        goto "cleanup"
    end if
    status = "ok"
    label "cleanup"
    cleaned += 1
    return {status, cleaned}
end function

sequence res = process(1, 0)
printf(1, "%s cleaned=%d\n", {res[1], res[2]})
