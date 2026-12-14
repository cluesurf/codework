SecretCounter {
    var count = 0;

    next {
        count = count + 1;
        ^count
    }
}

// var c = SecretCounter.new;
// [c.next, c.next].postln; // [1, 2]; c.count throws DoesNotUnderstandError
