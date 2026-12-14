package immutable_bindings_demo is
    constant server_port : integer := 8080;
    constant next_port   : integer := server_port + 1;
    function read_next_port return integer;
end package immutable_bindings_demo;

package body immutable_bindings_demo is
    function read_next_port return integer is
    begin
        -- Reassigning `server_port := 9090;` is rejected at compile time on a constant.
        return next_port;
    end function read_next_port;
end package body immutable_bindings_demo;
