traffic_light := enum:
    Red
    Yellow
    Green

NextLight(Light : traffic_light) : traffic_light =
    case (Light):
        traffic_light.Red => traffic_light.Green
        traffic_light.Green => traffic_light.Yellow
        traffic_light.Yellow => traffic_light.Red

RunTrafficLight() : tuple(traffic_light, traffic_light, traffic_light) =
    (NextLight(traffic_light.Red), NextLight(traffic_light.Green), NextLight(traffic_light.Yellow))
