function Int#(32) applyTwice(function Int#(32) fn(Int#(32) x), Int#(32) value);
    return fn(fn(value));
endfunction

function Int#(32) addThree(Int#(32) x) = x + 3;

Int#(32) result = applyTwice(addThree, 4); // 10
