`timescale 1ns/1ps

module testbench;
    logic [2:0]  operation;
    logic [31:0] operand_a;
    logic [31:0] operand_b;
    logic [31:0] result;
    logic        zero_flag;

    alu_combinational dut (
        .operation (operation),
        .operand_a (operand_a),
        .operand_b (operand_b),
        .result    (result),
        .zero_flag (zero_flag)
    );

    task automatic check_vector(
        input logic [2:0]  op,
        input logic [31:0] a,
        input logic [31:0] b,
        input logic [31:0] expected_result,
        input logic        expected_zero
    );
        operation = op;
        operand_a = a;
        operand_b = b;
        #1;
        assert (result === expected_result && zero_flag === expected_zero)
            else $fatal(1, "FAIL op=%0d got=%h z=%b expected=%h z=%b",
                        op, result, zero_flag, expected_result, expected_zero);
    endtask

    initial begin
        check_vector(3'd0, 32'h0000_002A, 32'h0000_0010, 32'h0000_003A, 1'b0);
        check_vector(3'd0, 32'hFFFF_FFFF, 32'h0000_0001, 32'h0000_0000, 1'b1);
        check_vector(3'd1, 32'h0000_0100, 32'h0000_0100, 32'h0000_0000, 1'b1);
        check_vector(3'd1, 32'h0000_0010, 32'h0000_0004, 32'h0000_000C, 1'b0);
        check_vector(3'd2, 32'hF0F0_AA55, 32'h0FF0_0F0F, 32'h00F0_0A05, 1'b0);
        check_vector(3'd3, 32'hF000_000F, 32'h00FF_00F0, 32'hF0FF_00FF, 1'b0);
        check_vector(3'd4, 32'hDEAD_BEEF, 32'hDEAD_BEEF, 32'h0000_0000, 1'b1);
        check_vector(3'd4, 32'h1234_5678, 32'hFFFF_FFFF, 32'hEDCB_A987, 1'b0);
        $display("PASS alu_combinational 8 vectors");
        $finish;
    end
endmodule
