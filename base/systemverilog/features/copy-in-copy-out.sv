module copy_in_copy_out;
    class ScoreHolder;
        local int score;
        int setter_calls = 0;

        function new(int initial_score);
            score = initial_score;
        endfunction

        function int get_score();
            return score;
        endfunction

        function void set_score(int next_score);
            score = next_score;
            setter_calls++;
        endfunction
    endclass

    task automatic clamp_and_double(inout int value);
        if (value > 10) value = 10;
        value = value * 2;
    endtask

    initial begin
        automatic ScoreHolder low_holder = new(6);
        automatic ScoreHolder high_holder = new(15);
        automatic int low_copy = low_holder.get_score();
        automatic int high_copy = high_holder.get_score();
        clamp_and_double(low_copy);
        low_holder.set_score(low_copy);
        clamp_and_double(high_copy);
        high_holder.set_score(high_copy);
        $display("low=%0d (sets=%0d) high=%0d (sets=%0d)",
                 low_holder.get_score(), low_holder.setter_calls,
                 high_holder.get_score(), high_holder.setter_calls);
    end
endmodule
