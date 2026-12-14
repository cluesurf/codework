module conditional_expressions;
    function automatic string classify(int temperature);
        const string tier = (temperature >= 30) ? "hot"
                          : (temperature >= 15) ? "mild"
                          : "cold";
        return tier;
    endfunction

    initial begin
        $display("%s %s %s", classify(32), classify(20), classify(5));
    end
endmodule
