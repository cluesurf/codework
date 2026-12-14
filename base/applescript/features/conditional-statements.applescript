on recordSign(n, logList)
    if n > 0 then
        set end of logList to "pos"
    else if n = 0 then
        set end of logList to "zero"
    else
        set end of logList to "neg"
    end if
end recordSign

set entries to {}
recordSign(3, entries)
recordSign(0, entries)
recordSign(-5, entries)
return entries
