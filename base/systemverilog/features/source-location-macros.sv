module source_location_macros;
    function automatic string log_here();
        return $sformatf("%s:%0d", `__FILE__, `__LINE__);
    endfunction

    initial begin
        $display("%s", log_here());
    end
endmodule
