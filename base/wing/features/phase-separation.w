// Preflight (compile-time) binding
let offset = 10;

// Inflight closure captures the preflight offset at compile time
let addCompileOffset = inflight (x: num): num => {
  return x + offset;
};

test "preflight and inflight phases stay distinct" {
  // Inflight (runtime) binding in phase 0
  let offset = 1;
  assert(addCompileOffset(5) == 15);
  assert(offset == 1);
}
