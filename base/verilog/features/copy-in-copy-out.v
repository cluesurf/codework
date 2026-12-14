module copy_in_out_demo;
    task clamp_and_double(inout integer value);
        begin
            if (value > 10)
                value = 10;
            value = value * 2;
        end
    endtask

    integer level;
    initial begin
        level = 14;
        // Value is copied in at call entry and written back on task return
        clamp_and_double(level);
        $display("%0d", level); // 20
    end
endmodule
