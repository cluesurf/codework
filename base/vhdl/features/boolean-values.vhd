package boolean_values_demo is
    constant is_ready    : boolean := true;
    constant has_error   : boolean := false;
    constant can_proceed : boolean := is_ready and (not has_error);
    constant is_blocked  : boolean := (not is_ready) or has_error;
    constant cmp_result  : boolean := false or (3 > 5);
    -- Integers such as 1 cannot be used where boolean is required.
end package boolean_values_demo;
