package step_interface is
    generic (
        DELTA : integer
    );
    constant STEP_DELTA : integer := DELTA;
end package step_interface;

package make_counter is
    generic (
        package step_pkg is new work.step_interface generic map (<>)
    );
    function increment(value : integer) return integer;
end package make_counter;

package body make_counter is
    function increment(value : integer) return integer is
    begin
        return value + step_pkg.STEP_DELTA;
    end function increment;
end package body make_counter;

package functor_usage is
    package step_five is new work.step_interface generic map (DELTA => 5);
    package counter_by_five is new work.make_counter generic map (step_pkg => step_five);
    constant result : integer := counter_by_five.increment(10);
end package functor_usage;
