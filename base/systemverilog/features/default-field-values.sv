module default_field_values;
    typedef struct {
        string host = "localhost";
        int    port = 8080;
        bit    tls  = 1'b0;
    } server_options_t;

    initial begin
        server_options_t options;
        options.port = 9000;
        $display("host=%s port=%0d tls=%0b", options.host, options.port, options.tls);
    end
endmodule
