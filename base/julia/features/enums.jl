@enum TrafficLight Red Yellow Green

function next_light(light::TrafficLight)::TrafficLight
    if light == Red
        return Green
    elseif light == Green
        return Yellow
    else
        return Red
    end
end

for state in (Red, Green, Yellow)
    println("next_light($state) -> ", next_light(state))
end
