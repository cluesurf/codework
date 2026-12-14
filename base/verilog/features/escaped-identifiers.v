module escaped_ident_demo;
    // Backslash-escaped identifier allows using reserved keyword 'module'
    reg [47:0] \module ;
    reg [47:0] \wire ;

    initial begin
        \module = "widget";
        \wire   = \module ;
        $display("%0s", \wire ); // widget
    end
endmodule
