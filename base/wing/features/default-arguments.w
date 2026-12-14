let greet = (name: str, punctuation: str?): str => {
  let mark = punctuation ?? "!";
  return "Hello, {name}{mark}";
};

assert(greet("Ada") == "Hello, Ada!");
assert(greet("Ada", "?") == "Hello, Ada?");
