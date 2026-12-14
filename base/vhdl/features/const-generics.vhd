package fixed_vec_pkg is
    generic (
        type element_t;
        constant length : positive
    );
    type fixed_vec is array (0 to length - 1) of element_t;
    function head(v : fixed_vec) return element_t;
    function vec_len(v : fixed_vec) return positive;
end package fixed_vec_pkg;

package body fixed_vec_pkg is
    function head(v : fixed_vec) return element_t is
    begin
        return v(0);
    end function head;

    function vec_len(v : fixed_vec) return positive is
    begin
        return v'length;
    end function vec_len;
end package body fixed_vec_pkg;

package const_generics_usage is
    package vec3_int is new work.fixed_vec_pkg
        generic map (element_t => integer, length => 3);
    constant sample : vec3_int.fixed_vec := (1, 2, 3);
    constant first  : integer            := vec3_int.head(sample);
    constant size   : positive           := vec3_int.vec_len(sample);
end package const_generics_usage;
