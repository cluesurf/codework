module parallel_squares (
    input  wire [47:0] xs_flat,
    output wire [47:0] ys_flat
);
    genvar i;
    generate
        for (i = 0; i < 6; i = i + 1) begin : lane
            wire [7:0] x = xs_flat[i*8 +: 8];
            assign ys_flat[i*8 +: 8] = x * x;
        end
    endgenerate
endmodule
