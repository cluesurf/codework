module csv_ns;
    function [63:0] format(input [15:0] a, input [15:0] b);
        format = {a, ",", b};
    endfunction
endmodule

module tsv_ns;
    function [63:0] format(input [15:0] a, input [15:0] b);
        format = {a, "\t", b};
    endfunction
endmodule

module main;
    csv_ns csv();
    tsv_ns tsv();
    initial begin
        $display("%0s", csv.format("10", "20"));
        $display("%0s", tsv.format("10", "20"));
    end
endmodule
