module shift_register #(
    parameter STAGES = 3,
    parameter WIDTH  = 8
) (
    input  wire             clk,
    input  wire [WIDTH-1:0] d_in,
    output wire [WIDTH-1:0] d_out
);
    reg [WIDTH-1:0] stage [0:STAGES-1];
    genvar i;
    generate
        for (i = 0; i < STAGES; i = i + 1) begin : reg_chain
            always @(posedge clk)
                stage[i] <= (i == 0) ? d_in : stage[i-1];
        end
    endgenerate
    assign d_out = stage[STAGES-1];
endmodule
