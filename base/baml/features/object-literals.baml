class User {
  name: string
  role: string

  function greet(self) -> string {
    `Hello, ${self.name}`
  }
}

function main() -> void {
  let user = User {
    name: "Ada",
    role: "admin",
  };
  log.info(user.greet());
  log.info(user.role);
}
