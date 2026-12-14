enum TrafficLight { red, yellow, green }

TrafficLight nextLight(TrafficLight light) => switch (light) {
      TrafficLight.red => TrafficLight.green,
      TrafficLight.green => TrafficLight.yellow,
      TrafficLight.yellow => TrafficLight.red,
    };

void main() {
  print(nextLight(TrafficLight.red));
  print(nextLight(TrafficLight.green));
  print(nextLight(TrafficLight.yellow));
}
