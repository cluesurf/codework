module functional_coverage;
    covergroup opcode_coverage with function sample(logic [2:0] opcode);
        coverpoint opcode {
            bins low  = {[0:3]};
            bins high = {[4:7]};
        }
    endgroup

    initial begin
        opcode_coverage coverage;
        coverage = new();
        coverage.sample(3'd1);
        coverage.sample(3'd2);
        $display("coverage after [1, 2] = %0.1f%%", coverage.get_inst_coverage());
        coverage.sample(3'd6);
        $display("coverage after [1, 2, 6] = %0.1f%%", coverage.get_inst_coverage());
    end
endmodule
