module packet_header;
    wire [3:0]  version = 4'd6;
    wire [3:0]  flags   = 4'd3;
    wire [7:0]  length  = 8'd42;
    wire [15:0] header  = {version, flags, length};

    wire [7:0] first_byte  = header[15:8];
    wire [7:0] second_byte = header[7:0];

    initial begin
        #1;
        $display("0x%02h 0x%02h", first_byte, second_byte); // 0x63 0x2a
    end
endmodule
