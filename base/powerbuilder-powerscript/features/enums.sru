// TrafficLight discrete state values
constant integer TRAFFIC_RED = 1
constant integer TRAFFIC_YELLOW = 2
constant integer TRAFFIC_GREEN = 3

public function integer of_next_light (integer ai_light);
CHOOSE CASE ai_light
    CASE TRAFFIC_RED
        RETURN TRAFFIC_GREEN
    CASE TRAFFIC_GREEN
        RETURN TRAFFIC_YELLOW
    CASE TRAFFIC_YELLOW
        RETURN TRAFFIC_RED
END CHOOSE
end function
