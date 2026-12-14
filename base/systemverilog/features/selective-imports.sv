package stats;
    function automatic int min(int a, int b);
        return (a < b) ? a : b;
    endfunction

    function automatic int max(int a, int b);
        return (a > b) ? a : b;
    endfunction

    function automatic int abs(int x);
        return (x < 0) ? -x : x;
    endfunction
endpackage

module selective_imports;
    import stats::min;
    import stats::max;

    initial begin
        $display("min=%0d max=%0d", min(3, 7), max(3, 7));
        // Referencing abs(-3) here is a compile error because abs is not imported.
    end
endmodule
