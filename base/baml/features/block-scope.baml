class ScopeSnapshot {
  innerTotal: int
  outerTotal: int
}

function blockScopeDemo() -> ScopeSnapshot {
  let total = 10;
  let innerTotal = 0;
  {
    let total = 25;
    innerTotal = total;
  }
  ScopeSnapshot { innerTotal: innerTotal, outerTotal: total }
}

function main() -> void {
  let result = blockScopeDemo();
  log.info(result.innerTotal);
  log.info(result.outerTotal);
}
