module packet_flags_demo;
    // Packed 8-bit register: [5:3] version, [2:1] priority_level, [0] active
    reg [7:0] packet_flags;

    wire [2:0] version        = packet_flags[5:3];
    wire [1:0] priority_level = packet_flags[2:1];
    wire       active         = packet_flags[0];

    initial begin
        packet_flags = {2'b00, 3'd5, 2'd3, 1'b1};
        #1;
        $display("v=%0d p=%0d a=%0b", version, priority_level, active); // 5, 3, 1
    end
endmodule
