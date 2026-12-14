module shadowing;
    function automatic int shadow_value();
        string value = "42";
        int parsed = value.atoi();
        begin
            int value = parsed;
            int doubled = value * 2;
            begin
                int value = doubled;
                return value;
            end
        end
    endfunction

    initial begin
        $display("final value = %0d", shadow_value());
    end
endmodule
