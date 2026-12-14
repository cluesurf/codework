let user = object {
  public let name : Text = "Ada";
  public let role : Text = "admin";

  public func greet() : Text {
    "Hello, " # name
  };
};

assert (user.greet() == "Hello, Ada");
assert (user.role == "admin");
