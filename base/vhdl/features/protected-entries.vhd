entity protected_entries_demo is
    port (
        transferred : out integer
    );
end entity protected_entries_demo;

architecture sim of protected_entries_demo is
    type single_buffer is protected
        procedure write_value(v : in integer);
        impure function has_data return boolean;
        procedure read_value(v : out integer);
    end protected single_buffer;

    type single_buffer is protected body
        variable stored   : integer := 0;
        variable has_item : boolean := false;

        procedure write_value(v : in integer) is
        begin
            stored   := v;
            has_item := true;
        end procedure write_value;

        impure function has_data return boolean is
        begin
            return has_item;
        end function has_data;

        procedure read_value(v : out integer) is
        begin
            assert has_item report "barrier closed" severity failure;
            v        := stored;
            has_item := false;
        end procedure read_value;
    end protected body single_buffer;

    shared variable buf : single_buffer;
    signal ready_pulse  : boolean := false;
begin
    writer : process
    begin
        wait for 5 ns;
        buf.write_value(88);
        ready_pulse <= true;
        wait;
    end process writer;

    reader : process
        variable out_val : integer;
    begin
        wait until ready_pulse and buf.has_data;
        buf.read_value(out_val);
        transferred <= out_val;
        wait;
    end process reader;
end architecture sim;
