type Node = {
  label : Text;
  children : [Int];
};

let first : Node = { label = "a"; children = [1, 2] };
let second : Node = { label = "a"; children = [1, 2] };
let different : Node = { label = "a"; children = [1, 3] };

assert (first == second);
assert (first != different);
