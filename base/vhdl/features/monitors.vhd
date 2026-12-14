entity monitors_demo is
    port (
        received : out integer
    );
end entity monitors_demo;

architecture sim of monitors_demo is
    type bounded_slot is protected
        procedure put(v : in integer);
        procedure take(v : out integer);
        impure function is_full return boolean;
    end protected bounded_slot;

    type bounded_slot is protected body
        variable data : integer := 0;
        variable full : boolean := false;

        procedure put(v : in integer) is
        begin
            data := v;
            full := true;
        end procedure put;

        procedure take(v : out integer) is
        begin
            v    := data;
            full := false;
        end procedure take;

        impure function is_full return boolean is
        begin
            return full;
        end function is_full;
    end protected body bounded_slot;

    shared variable slot : bounded_slot;
    signal notify        : boolean := false;
begin
    producer : process
    begin
        wait for 5 ns;
        slot.put(99);
        notify <= true;
        wait;
    end process producer;

    consumer : process
        variable value : integer;
    begin
        wait until notify and slot.is_full;
        slot.take(value);
        received <= value;
        wait;
    end process consumer;
end architecture sim;
