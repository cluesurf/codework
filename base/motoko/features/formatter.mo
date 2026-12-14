// Format Motoko sources deterministically with `mo-fmt` or Prettier:
//   mo-fmt format formatter.mo
//   npx prettier --plugin=prettier-plugin-motoko --write formatter.mo
module {
  public func greet(name : Text) : Text {
    "Hello, " # name # "!"
  };

  public func verify() : Bool {
    greet("Ada") == "Hello, Ada!"
  };
};
