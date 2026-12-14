enum TrafficLight { red, yellow, green }

TrafficLight nextLight(TrafficLight light) => switch (light) {
      TrafficLight.red => TrafficLight.green,
      TrafficLight.green => TrafficLight.yellow,
      TrafficLight.yellow => TrafficLight.red,
    };

void main() {
  print(nextLight(TrafficLight.red).name);
  print(nextLight(TrafficLight.green).name);
  print(nextLight(TrafficLight.yellow).name);
}
