module slices;
    initial begin
        automatic int items[$] = '{10, 20, 30, 40, 50};
        automatic int middle[$] = items[1:3];
        $display("slice=%p sum=%0d", middle, middle.sum());
    end
endmodule
