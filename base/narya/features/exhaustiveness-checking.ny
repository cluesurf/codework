def TrafficLight : Type := data [
| red.
| yellow.
| green.
]

def nextLight (light : TrafficLight) : TrafficLight := match light [
| red. => green.
| green. => yellow.
| yellow. => red.
]
