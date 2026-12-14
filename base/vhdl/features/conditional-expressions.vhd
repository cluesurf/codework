package weather_types is
    type weather_tier is (hot, mild, cold);
end package weather_types;

use work.weather_types.all;

entity conditional_expressions_demo is
    port (
        temp : in  integer;
        tier : out weather_tier
    );
end entity conditional_expressions_demo;

architecture rtl of conditional_expressions_demo is
begin
    -- Concurrent conditional expression selects one branch directly.
    tier <= hot  when temp >= 30 else
            mild when temp >= 15 else
            cold;
end architecture rtl;
