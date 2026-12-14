module associative_arrays;
    initial begin
        automatic int scores[string] = '{"ada": 95, "lin": 88, "sam": 91};
        scores["lin"] = 92;
        $display("lin=%0d ada=%0d", scores["lin"], scores["ada"]);
    end
endmodule
