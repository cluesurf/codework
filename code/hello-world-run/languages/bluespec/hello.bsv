module mkHello(Empty);
    rule hello;
        $display("Hello, World!");
        $finish(0);
    endrule
endmodule
