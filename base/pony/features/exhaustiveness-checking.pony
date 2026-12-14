primitive Red
primitive Yellow
primitive Green

type TrafficLight is (Red | Yellow | Green)

primitive Signals
  fun next_light(light: TrafficLight): TrafficLight =>
    match light
    | Red => Green
    | Green => Yellow
    | Yellow => Red
    end

  fun label(light: TrafficLight): String =>
    match light
    | Red => "Red"
    | Yellow => "Yellow"
    | Green => "Green"
    end

actor Main
  new create(env: Env) =>
    env.out.print(Signals.label(Signals.next_light(Red)))    // Green
    env.out.print(Signals.label(Signals.next_light(Green)))  // Yellow
    env.out.print(Signals.label(Signals.next_light(Yellow))) // Red
