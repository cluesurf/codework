# Compound += evaluates the indexed target expression exactly once.
call_counter := 0:

GetIndex := proc()
    global call_counter;
    call_counter += 1;
    return 1;
end proc:

BumpSlot := proc(counts::Array, get_index::procedure)
    counts[get_index()] += 5;
    return counts;
end proc:

counts := Array(0..1, [10, 20]):
BumpSlot(counts, GetIndex):
print([counts[0], counts[1]]); # [10, 25]
print(call_counter);           # 1
