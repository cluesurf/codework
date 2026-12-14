package escaped_identifiers_demo is
    function read_escaped return string;
end package escaped_identifiers_demo;

package body escaped_identifiers_demo is
    function read_escaped return string is
        -- Backslash-delimited extended identifiers allow reserved words as names.
        constant \type\ : string := "widget";
    begin
        return \type\;
    end function read_escaped;
end package body escaped_identifiers_demo;
