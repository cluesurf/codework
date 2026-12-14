package nominal_compatibility_demo is
    type account is record
        id : integer;
    end record account;

    type customer is record
        id : integer;
    end record customer;

    function close_account(target : account) return string;
    constant closed_msg : string;
    -- close_account(customer'(id => 1)) is rejected by nominal type checking.
end package nominal_compatibility_demo;

package body nominal_compatibility_demo is
    function close_account(target : account) return string is
    begin
        return "closed-" & to_string(target.id);
    end function close_account;

    constant closed_msg : string := close_account(account'(id => 1));
end package body nominal_compatibility_demo;
