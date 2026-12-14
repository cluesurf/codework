module immutable_bindings;
    function automatic int next_available_port();
        const int port = 8080;
        int next_port = port + 1;
        // Reassigning port = 9090 fails at compile time because port is const.
        return next_port;
    endfunction

    initial begin
        $display("next_port=%0d", next_available_port());
    end
endmodule
