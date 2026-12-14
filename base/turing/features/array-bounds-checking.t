function readAt (nums : array 0 .. 2 of int, index : int) : int
    result nums (index)
end readAt

var nums : array 0 .. 2 of int := init (10, 20, 30)
put readAt (nums, 2)
% Calling readAt (nums, 5) raises an out-of-bounds runtime error in Turing
