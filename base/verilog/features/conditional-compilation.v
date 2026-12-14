module path_separator;
    function [7:0] platform_sep(input reg dummy);
        begin
`ifdef WINDOWS
            platform_sep = "\\";
`else
            platform_sep = "/";
`endif
        end
    endfunction

    initial begin
        $display("%s", platform_sep(1'b0));
    end
endmodule
