package enums_demo is
    type traffic_light is (red, yellow, green);
    function next_light(light : traffic_light) return traffic_light;
    constant after_red    : traffic_light;
    constant after_green  : traffic_light;
    constant after_yellow : traffic_light;
end package enums_demo;

package body enums_demo is
    function next_light(light : traffic_light) return traffic_light is
    begin
        case light is
            when red    => return green;
            when green  => return yellow;
            when yellow => return red;
        end case;
    end function next_light;

    constant after_red    : traffic_light := next_light(red);
    constant after_green  : traffic_light := next_light(green);
    constant after_yellow : traffic_light := next_light(yellow);
end package body enums_demo;
