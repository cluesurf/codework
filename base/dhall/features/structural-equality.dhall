-- Normal-form equivalence (===) compares nested records and lists by value.
let Node = { label : Text, values : List Natural }

let left
    : Node
    = { label = "a", values = [ 1, 2 ] }

let right
    : Node
    = { label = "a", values = [ 1, 2 ] }

let different
    : Node
    = { label = "a", values = [ 1, 3 ] }

let _ = assert : left === right

-- Rejected at typecheck time because [ 1, 2 ] differs structurally from [ 1, 3 ]:
-- let _ = assert : left === different

in  { left, right, different }
