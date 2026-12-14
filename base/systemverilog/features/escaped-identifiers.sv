module escaped_identifiers;
    function automatic string read_escaped();
        string \type = "widget";
        return \type ;
    endfunction

    initial begin
        $display("%s", read_escaped());
    end
endmodule
