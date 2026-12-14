package overload_resolution_demo is
    function describe(value : integer) return string;
    function describe(value : string) return string;
    function describe(first, second : integer) return string;

    constant as_int  : string;
    constant as_text : string;
    constant as_pair : string;
end package overload_resolution_demo;

package body overload_resolution_demo is
    function describe(value : integer) return string is
    begin
        return "int: " & to_string(value);
    end function describe;

    function describe(value : string) return string is
    begin
        return "text: " & value;
    end function describe;

    function describe(first, second : integer) return string is
    begin
        return "pair: " & to_string(first + second);
    end function describe;

    constant as_int  : string := describe(42);
    constant as_text : string := describe("hi");
    constant as_pair : string := describe(3, 4);
end package body overload_resolution_demo;
