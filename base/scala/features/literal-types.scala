type Direction = "north" | "south" | "east" | "west"

def step(direction: Direction): (Int, Int) = direction match
  case "north" => (0, 1)
  case "south" => (0, -1)
  case "east" => (1, 0)
  case "west" => (-1, 0)

@main def run(): Unit =
  println(step("north"))
