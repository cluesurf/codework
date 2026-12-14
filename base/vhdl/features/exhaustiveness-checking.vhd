package exhaustiveness_demo is
    type traffic_light is (red, yellow, green);
    function next_light(light : traffic_light) return traffic_light;
end package exhaustiveness_demo;

package body exhaustiveness_demo is
    function next_light(light : traffic_light) return traffic_light is
    begin
        -- Omitting any enum variant without `when others` is a compile error.
        case light is
            when red    => return green;
            when green  => return yellow;
            when yellow => return red;
        end case;
    end function next_light;
end package body exhaustiveness_demo;
