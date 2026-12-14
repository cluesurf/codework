package output_parameters_demo is
    procedure try_parse_port(
        constant text     : in  string;
        variable port_num : out integer;
        variable ok       : out boolean
    );
end package output_parameters_demo;

package body output_parameters_demo is
    procedure try_parse_port(
        constant text     : in  string;
        variable port_num : out integer;
        variable ok       : out boolean
    ) is
        variable acc : integer := 0;
    begin
        if text'length = 0 then
            port_num := 0;
            ok       := false;
            return;
        end if;
        for i in text'range loop
            if text(i) < '0' or text(i) > '9' then
                port_num := 0;
                ok       := false;
                return;
            end if;
            acc := acc * 10 + (character'pos(text(i)) - character'pos('0'));
        end loop;
        port_num := acc;
        ok       := true;
    end procedure try_parse_port;
end package body output_parameters_demo;
