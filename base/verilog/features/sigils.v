`define SCORE_COUNT 2

module sigil_demo;
    integer count_val;
    integer scores [0:`SCORE_COUNT-1];
    integer meta_active;
    integer total;

    initial begin
        // Backtick (`) expands macros; dollar ($) invokes system tasks
        count_val   = 2;
        scores[0]   = 10;
        scores[1]   = 20;
        meta_active = 1;
        total       = count_val + `SCORE_COUNT;
        $display("total=%0d active=%0d", total, meta_active); // 4, 1
    end
endmodule
