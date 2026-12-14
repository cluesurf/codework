module enums;
    typedef enum {
        RED,
        YELLOW,
        GREEN
    } traffic_light_t;

    function automatic traffic_light_t next_light(traffic_light_t light);
        case (light)
            RED:     return GREEN;
            GREEN:   return YELLOW;
            YELLOW:  return RED;
            default: return RED;
        endcase
    endfunction

    initial begin
        $display("%s -> %s -> %s",
                 next_light(RED).name(),
                 next_light(GREEN).name(),
                 next_light(YELLOW).name());
    end
endmodule
