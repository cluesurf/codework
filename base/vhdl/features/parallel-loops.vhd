package parallel_types is
    type int_array is array (natural range <>) of integer;
end package parallel_types;

use work.parallel_types.all;

entity parallel_square is
    generic (
        LENGTH : positive := 6
    );
    port (
        xs : in  int_array(0 to LENGTH - 1);
        ys : out int_array(0 to LENGTH - 1)
    );
end entity parallel_square;

architecture rtl of parallel_square is
begin
    -- `for i in 0 to LENGTH - 1 generate` replicates independent concurrent lanes.
    sq_gen : for i in 0 to LENGTH - 1 generate
        ys(i) <= xs(i) * xs(i);
    end generate sq_gen;
end architecture rtl;
