module port_parser;
    task try_parse_port(
        input  [31:0] text,
        output integer port,
        output reg     ok
    );
        begin
            if (text == "8080") begin
                port = 8080;
                ok   = 1'b1;
            end else begin
                port = 0;
                ok   = 1'b0;
            end
        end
    endtask

    integer p;
    reg     valid;
    initial begin
        try_parse_port("8080", p, valid);
        $display("ok=%0b port=%0d", valid, p); // 1, 8080
        try_parse_port("abc", p, valid);
        $display("ok=%0b port=%0d", valid, p); // 0, 0
    end
endmodule
