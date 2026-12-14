bring util;

let fetchGreeting = inflight (name: str): str => {
  util.sleep(10ms);
  return "Hello, {name}!";
};

test "inflight function awaits async work" {
  let greeting = fetchGreeting("Ada");
  assert(greeting == "Hello, Ada!");
}
