let nickname: str? = nil;

let displayName = (name: str?): str => {
  if name == nil {
    return "guest";
  }
  return name ?? "guest";
};

assert(displayName(nickname) == "guest");
assert(displayName("") == "");
