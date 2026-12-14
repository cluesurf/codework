package null_literal_demo is
    type string_ptr is access string;
    function display_name(nickname : string_ptr) return string;
    procedure verify_null(absent_out : out string(1 to 5); present_out : out string(1 to 3));
end package null_literal_demo;

package body null_literal_demo is
    function display_name(nickname : string_ptr) return string is
    begin
        if nickname = null then
            return "guest";
        else
            return nickname.all;
        end if;
    end function display_name;

    procedure verify_null(absent_out : out string(1 to 5); present_out : out string(1 to 3)) is
        variable missing : string_ptr := null;
        variable ada     : string_ptr := new string'("Ada");
    begin
        absent_out  := display_name(missing);
        present_out := display_name(ada);
        deallocate(ada);
    end procedure verify_null;
end package body null_literal_demo;
