module clocked_sampler (
    input  wire       clk,
    input  wire       mask,
    input  wire [7:0] data,
    output reg  [7:0] held_sample
);
    initial held_sample = 8'd0;

    // Captures data only when mask is high and holds previous sample otherwise
    always @(posedge clk) begin
        if (mask)
            held_sample <= data;
    end
endmodule
