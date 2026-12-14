package labeled_exits_demo is
    type int_matrix is array (natural range <>, natural range <>) of integer;
    type coord_t is record
        row : integer;
        col : integer;
    end record coord_t;

    function find_in_grid(grid : int_matrix; target : integer) return coord_t;
end package labeled_exits_demo;

package body labeled_exits_demo is
    function find_in_grid(grid : int_matrix; target : integer) return coord_t is
        variable found : coord_t := (row => -1, col => -1);
    begin
        outer : for r in grid'range(1) loop
            for c in grid'range(2) loop
                if grid(r, c) = target then
                    found := (row => r, col => c);
                    exit outer;
                end if;
            end loop;
        end loop outer;
        return found;
    end function find_in_grid;
end package body labeled_exits_demo;
