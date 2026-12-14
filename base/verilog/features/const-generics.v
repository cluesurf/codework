module fixed_vec #(
    parameter WIDTH = 8,
    parameter N     = 4
) (
    input  wire [N*WIDTH-1:0] elements,
    output wire [WIDTH-1:0]   head
);
    generate
        if (N > 0) begin : non_empty
            assign head = elements[WIDTH-1:0];
        end
    endgenerate
endmodule
