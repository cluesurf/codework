use std.textio.all;

package conditional_statements_demo is
    procedure record_sign(constant n : in integer; variable log_line : inout line);
end package conditional_statements_demo;

package body conditional_statements_demo is
    procedure record_sign(constant n : in integer; variable log_line : inout line) is
    begin
        if n > 0 then
            write(log_line, string'("pos"));
        elsif n = 0 then
            write(log_line, string'("zero"));
        else
            write(log_line, string'("neg"));
        end if;
    end procedure record_sign;
end package body conditional_statements_demo;
