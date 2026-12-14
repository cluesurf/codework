module matrix_search;
    integer grid [0:1][0:2];
    integer r, c, found_row, found_col;

    initial begin
        grid[0][0] = 1; grid[0][1] = 2; grid[0][2] = 3;
        grid[1][0] = 4; grid[1][1] = 5; grid[1][2] = 6;
        found_row = -1; found_col = -1;
        begin : outer
            for (r = 0; r < 2; r = r + 1) begin
                for (c = 0; c < 3; c = c + 1) begin
                    if (grid[r][c] == 5) begin
                        found_row = r; found_col = c;
                        disable outer;
                    end
                end
            end
        end
        $display("(%0d, %0d)", found_row, found_col); // (1, 1)
    end
endmodule
