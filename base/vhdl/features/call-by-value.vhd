package call_by_value_demo is
    function add_ten_locally(amount : in integer) return integer;
    procedure run_check(returned_val : out integer; caller_price : out integer);
end package call_by_value_demo;

package body call_by_value_demo is
    function add_ten_locally(amount : in integer) return integer is
        variable local_amount : integer := amount;
    begin
        local_amount := local_amount + 10;
        return local_amount;
    end function add_ten_locally;

    procedure run_check(returned_val : out integer; caller_price : out integer) is
        variable price : integer := 50;
    begin
        returned_val := add_ten_locally(price);
        caller_price := price;
    end procedure run_check;
end package body call_by_value_demo;
