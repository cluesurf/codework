module output_parameters;
    function automatic bit try_parse_port(input string text, output int port);
        int parsed;
        if ($sscanf(text, "%d", parsed) == 1) begin
            port = parsed;
            return 1'b1;
        end
        port = 0;
        return 1'b0;
    endfunction

    initial begin
        int port_number;
        bit ok_valid;
        ok_valid = try_parse_port("8080", port_number);
        $display("valid=%0b port=%0d", ok_valid, port_number);
        ok_valid = try_parse_port("abc", port_number);
        $display("valid=%0b port=%0d", ok_valid, port_number);
    end
endmodule
