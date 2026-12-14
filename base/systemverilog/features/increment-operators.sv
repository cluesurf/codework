module increment_operators;
    initial begin
        automatic int counter = 5;
        automatic int before_increment = counter++;
        automatic int after_increment = ++counter;
        $display("before=%0d after=%0d counter=%0d",
                 before_increment, after_increment, counter);
    end
endmodule
