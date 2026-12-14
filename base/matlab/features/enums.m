classdef TrafficLight
    enumeration
        Red
        Yellow
        Green
    end

    methods
        function next = nextLight(light)
            switch light
                case TrafficLight.Red
                    next = TrafficLight.Green;
                case TrafficLight.Green
                    next = TrafficLight.Yellow;
                case TrafficLight.Yellow
                    next = TrafficLight.Red;
            end
        end
    end
end
