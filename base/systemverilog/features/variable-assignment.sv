module variable_assignment;
    function automatic int update_score();
        int score = 10;
        score = score + 15;
        score = 40;
        return score;
    endfunction

    initial begin
        $display("score = %0d", update_score());
    end
endmodule
