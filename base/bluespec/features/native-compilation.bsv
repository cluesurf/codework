// Compile to a standalone native Bluesim binary:
//   bsc -sim -g mkHello Hello.bsv && bsc -sim -e mkHello -o hello
package Hello;
(* synthesize *)
module mkHello(Empty);
    rule run;
        $display("Hello, Ada!");
        $finish(0);
    endrule
endmodule
endpackage
