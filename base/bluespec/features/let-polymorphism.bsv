function Tuple2#(Int#(32), String) demoLetPoly();
    function a id(a x) = x;
    return tuple2(id(42), id("ok"));
endfunction
