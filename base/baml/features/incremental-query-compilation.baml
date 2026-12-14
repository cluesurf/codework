// BAML's query-based compiler caches syntax and type queries per module:
// editing `compute` invalidates only its dependents while reusing `offset`.
function moduleA_offset() -> int {
  10
}

function moduleB_compute(x: int) -> int {
  x + moduleA_offset()
}

function main() -> void {
  log.info(moduleB_compute(32));
}
