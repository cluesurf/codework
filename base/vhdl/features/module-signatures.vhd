-- The package declaration serves as the public module signature.
package counter is
    type counter_t is record
        count : integer;
    end record counter_t;

    constant zero : counter_t := (count => 0);
    function inc(c : counter_t) return counter_t;
    function value(c : counter_t) return integer;
end package counter;

package body counter is
    -- Internal helper is private to the package body and inaccessible to callers.
    function reset(c : counter_t) return counter_t is
    begin
        return zero;
    end function reset;

    function inc(c : counter_t) return counter_t is
    begin
        return (count => c.count + 1);
    end function inc;

    function value(c : counter_t) return integer is
    begin
        return c.count;
    end function value;
end package body counter;
