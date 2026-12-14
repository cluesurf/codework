RecordSign := function(n, log)
    if n > 0 then
        Add(log, "pos");
    elif n = 0 then
        Add(log, "zero");
    else
        Add(log, "neg");
    fi;
end;

log := [];
RecordSign(-5, log);
RecordSign(0, log);
RecordSign(8, log);
Print(log, "\n");
