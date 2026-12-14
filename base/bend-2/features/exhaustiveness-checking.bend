type TrafficLight:
  case Red:
  case Yellow:
  case Green:

# Omitting any variant causes a compile-time exhaustiveness error.
def next_light(light: TrafficLight) -> TrafficLight:
  match light:
    case Red{}:
      Green{}
    case Green{}:
      Yellow{}
    case Yellow{}:
      Red{}

def main() -> TrafficLight & TrafficLight & TrafficLight:
  (next_light(Red{}), next_light(Green{}), next_light(Yellow{}))
