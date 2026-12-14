module endpoint (
    input  wire [8*11-1:0] host,
    input  wire [15:0]     port,
    input  wire            tls
);
    initial begin
        #1;
        $display("%0s://%0s:%0d", tls ? "https" : "http", host, port);
    end
endmodule

module connect_demo;
    // Port bindings specified by name in reordered form
    endpoint u_conn (
        .tls  (1'b1),
        .port (16'd443),
        .host ("example.com")
    );
endmodule
