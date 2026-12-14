package call_by_reference_demo is
    procedure swap_values(variable left : inout integer; variable right : inout integer);
    procedure verify_swap(alpha_out : out integer; beta_out : out integer);
end package call_by_reference_demo;

package body call_by_reference_demo is
    procedure swap_values(variable left : inout integer; variable right : inout integer) is
        variable saved : integer := left;
    begin
        left  := right;
        right := saved;
    end procedure swap_values;

    procedure verify_swap(alpha_out : out integer; beta_out : out integer) is
        variable alpha : integer := 10;
        variable beta  : integer := 25;
    begin
        swap_values(alpha, beta);
        alpha_out := alpha;
        beta_out  := beta;
    end procedure verify_swap;
end package body call_by_reference_demo;
