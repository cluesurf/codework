package operator_overloading_demo is
    type vec2 is record
        x : integer;
        y : integer;
    end record vec2;

    function "+"(left, right : vec2) return vec2;
    constant total_vec : vec2;
end package operator_overloading_demo;

package body operator_overloading_demo is
    function "+"(left, right : vec2) return vec2 is
    begin
        return (x => left.x + right.x, y => left.y + right.y);
    end function "+";

    constant total_vec : vec2 := vec2'(1, 2) + vec2'(3, 4);
end package body operator_overloading_demo;
