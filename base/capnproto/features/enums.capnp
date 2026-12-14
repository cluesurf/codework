@0xc1da56e0171b5710;

enum TrafficLight {
  red @0;
  yellow @1;
  green @2;
}

interface TrafficController {
  nextLight @0 (light :TrafficLight) -> (next :TrafficLight);
}

struct LightTransition {
  current @0 :TrafficLight;
  next @1 :TrafficLight;
}

const cycle :List(LightTransition) = [
  (current = red, next = green),
  (current = green, next = yellow),
  (current = yellow, next = red)
];
