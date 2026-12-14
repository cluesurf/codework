package named_arguments_demo is
    function connect(host : string; port_num : integer; tls : boolean) return string;
    constant endpoint : string;
end package named_arguments_demo;

package body named_arguments_demo is
    function connect(host : string; port_num : integer; tls : boolean) return string is
    begin
        if tls then
            return "https://" & host & ":" & to_string(port_num);
        else
            return "http://" & host & ":" & to_string(port_num);
        end if;
    end function connect;

    constant endpoint : string := connect(tls => true, port_num => 443, host => "example.com");
end package body named_arguments_demo;
