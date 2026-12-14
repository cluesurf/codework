module digit_separators;
    localparam int ONE_MILLION = 1_000_000;
    localparam logic [31:0] HEX_MILLION = 32'h000F_4240;

    initial begin
        $display("equal=%0b hex_match=%0b",
                 ONE_MILLION == 1000000,
                 HEX_MILLION == ONE_MILLION);
    end
endmodule
