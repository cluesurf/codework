`timescale 1ns/1ps

module testbench;
    reg         clock;
    reg         reset;
    reg         valid;
    reg  [7:0]  data_byte;
    wire [31:0] crc_out;

    crc32_pipeline dut (
        .clock     (clock),
        .reset     (reset),
        .valid     (valid),
        .data_byte (data_byte),
        .crc_out   (crc_out)
    );

    reg [7:0] check_bytes [0:8];
    integer i;

    initial clock = 1'b0;
    always #5 clock = ~clock;

    initial begin
        check_bytes[0] = 8'h31;
        check_bytes[1] = 8'h32;
        check_bytes[2] = 8'h33;
        check_bytes[3] = 8'h34;
        check_bytes[4] = 8'h35;
        check_bytes[5] = 8'h36;
        check_bytes[6] = 8'h37;
        check_bytes[7] = 8'h38;
        check_bytes[8] = 8'h39;

        reset = 1'b1;
        valid = 1'b0;
        data_byte = 8'd0;
        @(posedge clock);
        @(posedge clock);
        reset = 1'b0;
        #1;

        for (i = 0; i < 9; i = i + 1) begin
            valid = 1'b1;
            data_byte = check_bytes[i];
            @(posedge clock);
            #1;
        end
        valid = 1'b0;
        data_byte = 8'hFF;
        @(posedge clock);
        #1;

        if (crc_out !== 32'hCBF4_3926) begin
            $display("FAIL expected=cbf43926 got=%08x", crc_out);
            $finish_and_return(1);
        end
        $display("PASS crc32=%08x", crc_out);
        $finish;
    end
endmodule
