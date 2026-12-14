sequence grid = {{1, 2, 3}, {4, 5, 6}}
integer target = 5
sequence coords = {0, 0}

for row = 1 to length(grid) label "outer" do
    for col = 1 to length(grid[row]) do
        if grid[row][col] = target then
            coords = {row, col}
            exit "outer"
        end if
    end for
end for

printf(1, "Found at (%d, %d)\n", {coords[1], coords[2]})
