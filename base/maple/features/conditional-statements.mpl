# An if / elif / else statement executes exactly one branch for the numeric sign.
RecordSign := proc(n::numeric, log::Array)
    if n > 0 then
        ArrayTools:-Append(log, "pos");
    elif n = 0 then
        ArrayTools:-Append(log, "zero");
    else
        ArrayTools:-Append(log, "neg");
    end if;
    return convert(log, list);
end proc:

print(RecordSign(4, Array(1..0)));  # ["pos"]
print(RecordSign(0, Array(1..0)));  # ["zero"]
print(RecordSign(-9, Array(1..0))); # ["neg"]
