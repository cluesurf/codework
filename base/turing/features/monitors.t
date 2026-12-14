monitor BoundedSlot
    export putValue, takeValue
    var stored : int := 0
    var full : boolean := false
    var notEmpty, notFull : condition
    procedure putValue (v : int)
        if full then wait notFull end if
        stored := v
        full := true
        signal notEmpty
    end putValue
    procedure takeValue (var out : int)
        if not full then wait notEmpty end if
        out := stored
        full := false
        signal notFull
    end takeValue
end BoundedSlot

process producer
    BoundedSlot.putValue (99)
end producer
var received : int
fork producer
BoundedSlot.takeValue (received)
put received
