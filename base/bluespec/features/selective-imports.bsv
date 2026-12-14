package Stats;
    export min, max;
    function Int#(32) min(Int#(32) a, Int#(32) b) = (a < b) ? a : b;
    function Int#(32) max(Int#(32) a, Int#(32) b) = (a > b) ? a : b;
    function Int#(32) abs(Int#(32) a) = (a < 0) ? -a : a;
endpackage

package Main;
    import Stats::*;
    Int#(32) lo = min(3, 7);   // in scope
    Int#(32) hi = max(3, 7);   // in scope
    // abs(-3) is an unbound-name error because abs is not exported
endpackage
