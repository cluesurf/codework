(
~count = 5;
~step = { |c| c + 1 };
~worker = Routine({
    loop {
        ~count = ~step.value(~count);
        ~count.yield;
    }
});
~step = { |c| c + 10 }; // hot-replace step behavior while preserving ~count = 5
~worker.next.postln; // 15
)
