%macro matrix_multiply_summary(dimension=3, a_dataset=work.matrix_a, b_dataset=work.matrix_b, out_dataset=work.matmul_result);
    data &out_dataset.;
        array mat_a[&dimension., &dimension.] _temporary_;
        array mat_b[&dimension., &dimension.] _temporary_;
        array mat_c[&dimension., &dimension.] _temporary_;

        do until (eof_a);
            set &a_dataset. end=eof_a;
            mat_a[row_index, col_index] = value;
        end;

        do until (eof_b);
            set &b_dataset. end=eof_b;
            mat_b[row_index, col_index] = value;
        end;

        do i = 1 to &dimension.;
            do j = 1 to &dimension.;
                mat_c[i, j] = 0.0;
            end;
            do k = 1 to &dimension.;
                aik = mat_a[i, k];
                do j = 1 to &dimension.;
                    mat_c[i, j] + aik * mat_b[k, j];
                end;
            end;
        end;

        size = &dimension.;
        trace_val = 0.0;
        total_sum = 0.0;
        do i = 1 to &dimension.;
            trace_val + mat_c[i, i];
            do j = 1 to &dimension.;
                total_sum + mat_c[i, j];
            end;
        end;

        mid_index = floor(&dimension. / 2) + 1;
        corner_first = mat_c[1, 1];
        corner_mid = mat_c[mid_index, mid_index];
        corner_last = mat_c[&dimension., &dimension.];

        keep size trace_val total_sum corner_first corner_mid corner_last;
        output;
        stop;
    run;
%mend matrix_multiply_summary;
