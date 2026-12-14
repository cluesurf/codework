procedure recordSign (n : int, var log : flexible array 1 .. * of string)
    new log, upper (log) + 1
    if n > 0 then
        log (upper (log)) := "pos"
    elsif n = 0 then
        log (upper (log)) := "zero"
    else
        log (upper (log)) := "neg"
    end if
end recordSign

var entries : flexible array 1 .. 0 of string
recordSign (4, entries)
recordSign (0, entries)
recordSign (-2, entries)
put entries (1), " ", entries (2), " ", entries (3)
