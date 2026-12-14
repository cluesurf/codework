// Pony models enums as a union of singleton primitives.
primitive Red
primitive Yellow
primitive Green

type TrafficLight is (Red | Yellow | Green)

primitive Lights
  fun next_light(light: TrafficLight): TrafficLight =>
    match light
    | Red => Green
    | Green => Yellow
    | Yellow => Red
    end

  fun name(light: TrafficLight): String =>
    match light
    | Red => "Red"
    | Yellow => "Yellow"
    | Green => "Green"
    end

actor Main
  new create(env: Env) =>
    env.out.print(Lights.name(Lights.next_light(Red)))    // Green
    env.out.print(Lights.name(Lights.next_light(Green)))  // Yellow
    env.out.print(Lights.name(Lights.next_light(Yellow))) // Red
