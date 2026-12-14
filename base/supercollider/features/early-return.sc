(
var firstEven = { |nums|
    block { |break|
        nums.do { |n|
            if (n.even) { break.value(n) };
        };
        -1
    }
};
[firstEven.value([3, 7, 8, 10]), firstEven.value([1, 3, 5])].postln;
)
