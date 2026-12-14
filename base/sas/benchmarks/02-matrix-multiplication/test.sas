%include "code.sas";

data work.matrix_a;
    do row_index = 1 to 3;
        do col_index = 1 to 3;
            value = (row_index - 1) * 3 + col_index;
            output;
        end;
    end;
run;

data work.matrix_b;
    do row_index = 1 to 3;
        do col_index = 1 to 3;
            value = 10 - ((row_index - 1) * 3 + col_index);
            output;
        end;
    end;
run;

%matrix_multiply_summary(dimension=3, a_dataset=work.matrix_a, b_dataset=work.matrix_b, out_dataset=work.matmul_result);

data _null_;
    set work.matmul_result;
    file print;
    if abs(trace_val - 189.0) > 1e-4 or abs(total_sum - 621.0) > 1e-4 or
       abs(corner_first - 30.0) > 1e-4 or abs(corner_mid - 69.0) > 1e-4 or
       abs(corner_last - 90.0) > 1e-4 then do;
        put "FAIL matrix summary mismatch";
        abort cancel 1;
    end;
    put "size " size best12.;
    put "trace " trace_val 14.6;
    put "sum " total_sum 14.6;
    put "corners " corner_first 12.6 " " corner_mid 12.6 " " corner_last 12.6;
run;
