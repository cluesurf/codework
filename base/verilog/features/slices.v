module slice_sum;
    reg [39:0] items;
    wire [23:0] middle;
    wire [7:0]  total;

    // Elements packed LSB-first: [10, 20, 30, 40, 50]
    assign middle = items[8 +: 24]; // indices 1..3: [20, 30, 40]
    assign total  = middle[7:0] + middle[15:8] + middle[23:16];

    initial begin
        items = {8'd50, 8'd40, 8'd30, 8'd20, 8'd10};
        #1;
        $display("%0d", total); // 90
    end
endmodule
