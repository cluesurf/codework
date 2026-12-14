module pattern_guards;
    typedef struct {
        int x;
        int y;
    } int_pair_t;

    function automatic string compare_pair(int_pair_t pair);
        case (pair) matches
            '{.x, .y} &&& (x == y): return "equal";
            '{.x, .y} &&& (x > y):  return "greater";
            '{.x, .y} &&& (x < y):  return "less";
            default:                return "equal";
        endcase
    endfunction

    initial begin
        $display("%s %s %s",
                 compare_pair('{3, 3}),
                 compare_pair('{5, 2}),
                 compare_pair('{1, 4}));
    end
endmodule
