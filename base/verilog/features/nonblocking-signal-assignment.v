module swap_registers (
    input  wire       clk,
    output reg  [7:0] a,
    output reg  [7:0] b
);
    initial begin
        a = 8'd1;
        b = 8'd2;
    end

    always @(posedge clk) begin
        a <= b;
        b <= a;
    end
endmodule
