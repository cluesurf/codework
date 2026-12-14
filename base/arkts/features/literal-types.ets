export type Direction = "north" | "south" | "east" | "west";

export function step(direction: Direction): [number, number] {
  switch (direction) {
    case "north":
      return [0, 1];
    case "south":
      return [0, -1];
    case "east":
      return [1, 0];
    case "west":
      return [-1, 0];
  }
}

// Misspelled literals such as step("up") fail at compile time.
console.log(step("north"));
