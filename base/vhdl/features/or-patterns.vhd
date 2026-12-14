package or_patterns_demo is
    subtype day_code is string(1 to 3);
    function is_weekend(day : day_code) return boolean;
    constant sat_ok : boolean;
    constant sun_ok : boolean;
    constant mon_ok : boolean;
end package or_patterns_demo;

package body or_patterns_demo is
    function is_weekend(day : day_code) return boolean is
    begin
        case day is
            when "Sat" | "Sun" => return true;
            when others        => return false;
        end case;
    end function is_weekend;

    constant sat_ok : boolean := is_weekend("Sat");
    constant sun_ok : boolean := is_weekend("Sun");
    constant mon_ok : boolean := is_weekend("Mon");
end package body or_patterns_demo;
