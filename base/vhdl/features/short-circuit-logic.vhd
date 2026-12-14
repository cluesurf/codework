package short_circuit_demo is
    function safe_divides(divisor, dividend : integer) return boolean;
    procedure run_probe_check(shorted_out : out boolean; count_out : out integer);
end package short_circuit_demo;

package body short_circuit_demo is
    function safe_divides(divisor, dividend : integer) return boolean is
    begin
        -- VHDL boolean `and` short-circuits, preventing division by zero.
        return (divisor /= 0) and ((dividend mod divisor) = 0);
    end function safe_divides;

    procedure run_probe_check(shorted_out : out boolean; count_out : out integer) is
        variable probe_count : integer := 0;
        impure function probe_side_effect return boolean is
        begin
            probe_count := probe_count + 1;
            return true;
        end function probe_side_effect;
    begin
        -- `true or probe_side_effect` short-circuits so probe_count remains 0.
        shorted_out := true or probe_side_effect;
        count_out   := probe_count;
    end procedure run_probe_check;
end package body short_circuit_demo;
