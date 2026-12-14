var slots : array 1 .. 2 of int := init (0, 0)
monitor Barrier
    export done, joinAll
    var finished : int := 0
    var ready : condition
    procedure done
        finished := finished + 1
        if finished = 2 then signal ready end if
    end done
    procedure joinAll
        if finished < 2 then wait ready end if
    end joinAll
end Barrier

process sumThree (a, b, c, idx : int)
    slots (idx) := a + b + c
    Barrier.done
end sumThree
fork sumThree (1, 2, 3, 1)
fork sumThree (4, 5, 6, 2)
Barrier.joinAll
put slots (1) + slots (2)
