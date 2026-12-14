// Transpile to readable Verilog with: bsc -verilog -g mkGreet Greet.bsv
package Greet;
function String greet(String name) = "Hello, " + name + "!";

(* synthesize *)
module mkGreet(Empty);
    rule run;
        $display(greet("Ada")); // "Hello, Ada!"
        $finish(0);
    endrule
endmodule
endpackage
