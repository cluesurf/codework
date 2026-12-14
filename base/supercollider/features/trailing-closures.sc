StepRunner {
    *repeatTimes { |count, action|
        var items = Array.new(count);
        count.do { |i| items.add(action.value(i)) };
        ^items
    }
}

// Trailing closure outside parentheses:
// StepRunner.repeatTimes(3) { |step| step }.postln; // [0, 1, 2]
