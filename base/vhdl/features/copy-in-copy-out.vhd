package copy_in_copy_out_demo is
    -- Scalar inout parameters in VHDL copy in at entry and copy out on return.
    procedure clamp_and_double(variable value : inout integer);
    type score_holder is protected
        impure function get_score return integer;
        procedure set_score(next_val : in integer);
        impure function write_count return integer;
    end protected score_holder;
end package copy_in_copy_out_demo;

package body copy_in_copy_out_demo is
    procedure clamp_and_double(variable value : inout integer) is
    begin
        if value > 10 then
            value := 10;
        end if;
        value := value * 2;
    end procedure clamp_and_double;

    type score_holder is protected body
        variable stored : integer := 6;
        variable writes : integer := 0;

        impure function get_score return integer is
        begin
            return stored;
        end function get_score;

        procedure set_score(next_val : in integer) is
        begin
            stored := next_val;
            writes := writes + 1;
        end procedure set_score;

        impure function write_count return integer is
        begin
            return writes;
        end function write_count;
    end protected body score_holder;
end package body copy_in_copy_out_demo;
