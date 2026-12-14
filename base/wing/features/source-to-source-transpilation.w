// Transpile to JavaScript and run with: wing compile main.w && wing test main.w
let greet = inflight (name: str): str => {
  return "Hello, {name}!";
};

test "transpiled JavaScript executes identically" {
  assert(greet("Ada") == "Hello, Ada!");
}
