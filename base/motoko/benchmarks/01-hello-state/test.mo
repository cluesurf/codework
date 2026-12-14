import Code "code";

let state = Code.HelloState("Hello, world!");
assert (state.getGreeting() == "Hello, world!");
assert (state.getVersion() == 1);

let repeated = Code.HelloState("Hello, state!");
let first = repeated.getGreeting();
let second = repeated.getGreeting();
assert (first == second and first == "Hello, state!");
