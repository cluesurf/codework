package static_typing_demo is
    function line_total(unit_price : integer; quantity : integer) return integer;
    -- Passing non-integer arguments is rejected at analysis time.
    constant invoice_total : integer;
end package static_typing_demo;

package body static_typing_demo is
    function line_total(unit_price : integer; quantity : integer) return integer is
    begin
        return unit_price * quantity;
    end function line_total;

    constant invoice_total : integer := line_total(15, 3);
end package body static_typing_demo;
