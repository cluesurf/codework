module first_or_default #(
    parameter WIDTH = 32,
    parameter COUNT = 2
) (
    input  wire [COUNT*WIDTH-1:0] items,
    input  wire                   has_items,
    input  wire [WIDTH-1:0]       fallback,
    output wire [WIDTH-1:0]       result
);
    assign result = has_items ? items[WIDTH-1:0] : fallback;
endmodule

module demo;
    wire [31:0] int_out;
    wire [31:0] str_out;
    first_or_default #(.WIDTH(32), .COUNT(2)) u_int (
        .items({32'd20, 32'd10}), .has_items(1'b1), .fallback(32'd0), .result(int_out)
    );
    first_or_default #(.WIDTH(32), .COUNT(1)) u_str (
        .items(32'd0), .has_items(1'b0), .fallback("none"), .result(str_out)
    );
endmodule
