function addOne(n: int) -> int {
  n + 1
}

function square(n: int) -> int {
  n * n
}

function applyAll(steps: ((int) -> int)[], start: int) -> int {
  let current = start;
  for (let step in steps) {
    current = step(current);
  }
  current
}

function main() -> void {
  log.info(applyAll([addOne, square], 3));
}
