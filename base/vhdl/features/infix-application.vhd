package infix_application_demo is
    type divisor is range 1 to integer'high;
    function divides(a, b : integer) return boolean;
    -- VHDL supports infix invocation for overloaded operator functions.
    function "mod"(a : divisor; b : integer) return boolean;
end package infix_application_demo;

package body infix_application_demo is
    function divides(a, b : integer) return boolean is
    begin
        return (b mod a) = 0;
    end function divides;

    function "mod"(a : divisor; b : integer) return boolean is
    begin
        return divides(integer(a), b);
    end function "mod";
end package body infix_application_demo;

package infix_usage is
    use work.infix_application_demo.all;
    constant twelve_by_three : boolean := divisor(3) mod 12;
    constant twelve_by_five  : boolean := divisor(5) mod 12;
end package infix_usage;
