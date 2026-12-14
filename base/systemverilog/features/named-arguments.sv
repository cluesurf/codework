module named_arguments;
    function automatic string connect(string host, int port, bit tls);
        string scheme = tls ? "https" : "http";
        return $sformatf("%s://%s:%0d", scheme, host, port);
    endfunction

    initial begin
        automatic string endpoint = connect(.tls(1'b1), .port(443), .host("example.com"));
        $display("%s", endpoint);
    end
endmodule
