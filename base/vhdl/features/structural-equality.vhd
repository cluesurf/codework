package structural_equality_demo is
    type int2_array is array (0 to 1) of integer;
    type node_t is record
        tag    : character;
        values : int2_array;
    end record node_t;

    constant first_node  : node_t := (tag => 'a', values => (1, 2));
    constant second_node : node_t := (tag => 'a', values => (1, 2));
    constant third_node  : node_t := (tag => 'a', values => (1, 3));

    -- Built-in `=` compares records and nested arrays recursively by value.
    constant equal_nodes     : boolean := (first_node = second_node);
    constant different_nodes : boolean := (first_node = third_node);
end package structural_equality_demo;
