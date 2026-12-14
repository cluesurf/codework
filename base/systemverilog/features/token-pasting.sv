`define DECLARE_COUNTER(name) int counter_``name = 0

module token_pasting;
    function automatic int count_hit();
        `DECLARE_COUNTER(hits);
        counter_hits++;
        return counter_hits;
    endfunction

    initial begin
        $display("counter_hits = %0d", count_hit());
    end
endmodule
