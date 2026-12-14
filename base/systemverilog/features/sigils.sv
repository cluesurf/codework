// SystemVerilog uses $ for system functions and unbounded queue bounds [$],
// ' for assignment patterns, and ` for compiler directives.
module sigils;
    function automatic int summarize_sigils();
        int count = 2;
        int scores[$] = '{10, 20};
        int meta[string] = '{"active": 1};
        if (meta["active"] == 1) begin
            return count + $size(scores);
        end
        return count;
    endfunction

    initial begin
        $display("%0d", summarize_sigils());
    end
endmodule
