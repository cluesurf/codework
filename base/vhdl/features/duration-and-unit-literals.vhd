package duration_literals_demo is
    constant timeout       : time    := 2 min + 30 sec;
    constant total_millis  : integer := timeout / 1 ms;
    constant total_seconds : integer := timeout / 1 sec;
end package duration_literals_demo;
