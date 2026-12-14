# Threads:-Create runs independent workers and Threads:-Wait joins them deterministically.
ThreadedSum := proc(left::list(integer), right::list(integer))
    local slots, Worker, t1, t2;
    slots := Array(1..2, 0);
    Worker := proc(slot_index::posint, nums::list(integer))
        slots[slot_index] := add(n, n in nums);
    end proc;
    t1 := Threads:-Create(Worker(1, left));
    t2 := Threads:-Create(Worker(2, right));
    Threads:-Wait(t1, t2);
    return slots[1] + slots[2];
end proc:

print(ThreadedSum([1, 2, 3], [4, 5, 6])); # 21
