type Direction = "north" | "south" | "east" | "west"

class Delta {
  dx: int
  dy: int
}

function step(direction: Direction) -> Delta {
  match (direction) {
    "north" => Delta { dx: 0, dy: 1 },
    "south" => Delta { dx: 0, dy: -1 },
    "east" => Delta { dx: 1, dy: 0 },
    "west" => Delta { dx: -1, dy: 0 },
  }
}

function main() -> void {
  let move = step("north");
  log.info(move.dy);
}
