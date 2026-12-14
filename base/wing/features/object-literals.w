struct UserObject {
  name: str;
  role: str;
  greet: (): str;
}

let user = UserObject {
  name: "Ada",
  role: "admin",
  greet: (): str => { return "Hello, Ada"; },
};

assert(user.role == "admin");
assert(user.greet() == "Hello, Ada");
