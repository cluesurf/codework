module compound_assignment;
    int call_counter = 0;

    function automatic int get_index();
        call_counter++;
        return 1;
    endfunction

    task automatic bump_slot(ref int counts[2]);
        counts[get_index()] += 5;
    endtask

    initial begin
        automatic int counts[2] = '{10, 20};
        bump_slot(counts);
        $display("counts=[%0d, %0d] calls=%0d", counts[0], counts[1], call_counter);
    end
endmodule
