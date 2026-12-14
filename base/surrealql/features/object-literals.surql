LET $user = {
  name: "Ada",
  role: "admin",
  greet: || "Hello, Ada",
};

RETURN {
  name: $user.name,
  role: $user.role,
  greeting: ($user.greet)(),
};
