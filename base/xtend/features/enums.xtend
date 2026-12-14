enum TrafficLight {
    Red, Yellow, Green
}

class TrafficSignal {
    def static TrafficLight nextLight(TrafficLight light) {
        switch light {
            case Red: TrafficLight.Green
            case Green: TrafficLight.Yellow
            case Yellow: TrafficLight.Red
        }
    }

    def static void main(String[] args) {
        println(nextLight(TrafficLight.Red))    // Green
        println(nextLight(TrafficLight.Green))  // Yellow
        println(nextLight(TrafficLight.Yellow)) // Red
    }
}
