module nonblocking_signal_assignment;
    logic clock = 1'b0;
    int a = 1;
    int b = 2;

    always_ff @(posedge clock) begin
        a <= b;
        b <= a;
    end

    initial begin
        #5 clock = 1'b1;
        #1 $display("after tick: (a=%0d, b=%0d)", a, b);
    end
endmodule
