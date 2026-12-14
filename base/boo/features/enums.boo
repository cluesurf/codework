enum TrafficLight:
    Red
    Yellow
    Green

def nextLight(light as TrafficLight) as TrafficLight:
    if light == TrafficLight.Red:
        return TrafficLight.Green
    elif light == TrafficLight.Green:
        return TrafficLight.Yellow
    return TrafficLight.Red

print(nextLight(TrafficLight.Red))     # Green
print(nextLight(TrafficLight.Green))   # Yellow
print(nextLight(TrafficLight.Yellow))  # Red
