package container_pkg is
    generic (
        type value_t;
        constant default_value : value_t
    );
    type container_t is record
        value : value_t;
    end record container_t;

    function make_container(v : value_t := default_value) return container_t;
end package container_pkg;

package body container_pkg is
    function make_container(v : value_t := default_value) return container_t is
    begin
        return (value => v);
    end function make_container;
end package body container_pkg;

package default_type_usage is
    subtype text5 is string(1 to 5);
    package default_container is new work.container_pkg
        generic map (value_t => text5, default_value => "ready");
    package int_container is new work.container_pkg
        generic map (value_t => integer, default_value => 0);

    constant ready_box : default_container.container_t := default_container.make_container;
    constant int_box   : int_container.container_t     := int_container.make_container(42);
end package default_type_usage;
