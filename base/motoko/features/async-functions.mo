actor Greeter {
  func loadPrefix() : async* Text {
    "Hello"
  };

  public func fetchGreeting(name : Text) : async Text {
    let prefix : Text = await* loadPrefix();
    prefix # ", " # name # "!"
  };
};
