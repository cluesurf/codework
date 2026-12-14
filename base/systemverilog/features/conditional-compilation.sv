module conditional_compilation;
    function automatic string platform_separator();
`ifdef WINDOWS
        return "\\";
`else
        return "/";
`endif
    endfunction

    initial begin
        $display("separator=%s", platform_separator());
    end
endmodule
