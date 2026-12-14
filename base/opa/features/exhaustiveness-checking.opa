type TrafficLight = { red } or { yellow } or { green }

function TrafficLight nextLight(TrafficLight light) {
  match (light) {
    case { red }: { green }
    case { green }: { yellow }
    case { yellow }: { red }
  }
}

function string lightName(TrafficLight light) {
  match (light) {
    case { red }: "Red"
    case { yellow }: "Yellow"
    case { green }: "Green"
  }
}

println(lightName(nextLight({ red })));
println(lightName(nextLight({ green })));
println(lightName(nextLight({ yellow })));
