interface Greeter;
    method String greet(String name);
endinterface

module mkFriendlyGreeter(Greeter);
    method String greet(String name) = "Hello, " + name + "!";
endmodule

module mkMain(Empty);
    Greeter g <- mkFriendlyGreeter;
    rule run;
        $display(g.greet("Ada")); // "Hello, Ada!"
        $finish(0);
    endrule
endmodule
