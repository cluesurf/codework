module score_tracker;
    integer score;

    initial begin
        score = 10;
        score = score + 15;
        score = 40;
        $display("%0d", score); // 40
    end
endmodule
