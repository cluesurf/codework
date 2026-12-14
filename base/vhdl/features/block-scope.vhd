entity block_scope_demo is
    port (
        inner_total : out integer;
        outer_total : out integer
    );
end entity block_scope_demo;

architecture rtl of block_scope_demo is
    constant total : integer := 10;
begin
    inner_scope : block
        constant total : integer := 25;
    begin
        inner_total <= total;
    end block inner_scope;

    outer_total <= total;
end architecture rtl;
