package pretest_loops_demo is
    function halvings(n : integer) return integer;
    constant steps_16 : integer;
    constant steps_1  : integer;
end package pretest_loops_demo;

package body pretest_loops_demo is
    function halvings(n : integer) return integer is
        variable value : integer := n;
        variable steps : integer := 0;
    begin
        while value > 1 loop
            value := value / 2;
            steps := steps + 1;
        end loop;
        return steps;
    end function halvings;

    constant steps_16 : integer := halvings(16);
    constant steps_1  : integer := halvings(1);
end package body pretest_loops_demo;
