`timescale 1ns/1ps

module testbench;
    logic        clock;
    logic        reset;
    logic        valid;
    logic [7:0]  data_byte;
    logic [31:0] crc_out;

    crc32_pipeline dut (
        .clock     (clock),
        .reset     (reset),
        .valid     (valid),
        .data_byte (data_byte),
        .crc_out   (crc_out)
    );

    localparam logic [7:0] CHECK_BYTES [0:8] = '{
        8'h31, 8'h32, 8'h33, 8'h34, 8'h35, 8'h36, 8'h37, 8'h38, 8'h39
    };

    initial clock = 1'b0;
    always #5 clock = ~clock;

    initial begin
        reset = 1'b1;
        valid = 1'b0;
        data_byte = 8'd0;
        repeat (2) @(posedge clock);
        reset = 1'b0;
        #1;

        for (int i = 0; i < 9; ++i) begin
            valid = 1'b1;
            data_byte = CHECK_BYTES[i];
            @(posedge clock);
            #1;
        end
        valid = 1'b0;
        data_byte = 8'hFF;
        @(posedge clock);
        #1;

        assert (crc_out === 32'hCBF4_3926)
            else $fatal(1, "FAIL expected=cbf43926 got=%08x", crc_out);
        $display("PASS crc32=%08x", crc_out);
        $finish;
    end
endmodule
