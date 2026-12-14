package ScopeDemo;
    Int#(32) base = 10;

    function Int#(32) addBase(Int#(32) x);
        return x + base; // resolves surrounding base = 10
    endfunction

    function Int#(32) caller();
        Int#(32) base = 100;
        return addBase(5); // returns 15, not 105
    endfunction
endpackage
