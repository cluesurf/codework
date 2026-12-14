module labeled_exits;
    task automatic find_cell(
        input  int grid[2][3],
        input  int target,
        output int found_row,
        output int found_column
    );
        found_row = -1;
        found_column = -1;
        begin : outer
            for (int row = 0; row < 2; row++) begin
                for (int column = 0; column < 3; column++) begin
                    if (grid[row][column] == target) begin
                        found_row = row;
                        found_column = column;
                        disable outer;
                    end
                end
            end
        end
    endtask

    initial begin
        automatic int grid[2][3] = '{'{1, 2, 3}, '{4, 5, 6}};
        int row;
        int column;
        find_cell(grid, 5, row, column);
        $display("(%0d, %0d)", row, column);
        find_cell(grid, 9, row, column);
        $display("(%0d, %0d)", row, column);
    end
endmodule
