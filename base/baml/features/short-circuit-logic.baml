class Probe {
  count: int

  function trigger(self) -> bool {
    self.count += 1;
    true
  }
}

function safeDivides(divisor: int, dividend: int) -> bool {
  divisor != 0 && (dividend % divisor == 0)
}

function main() -> void {
  let probe = Probe { count: 0 };
  let divides = safeDivides(0, 10);
  let skipped = true || probe.trigger();
  log.info(divides);
  log.info(skipped);
  log.info(probe.count);
}
