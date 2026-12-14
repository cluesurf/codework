def greet:
  "Hello, \(.name)";

{ name: "Ada", role: "admin" } as $user
| {
    user: $user,
    greeting: ($user | greet)
  }
