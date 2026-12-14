module {
  public class HelloState(initialGreeting : Text) {
    let greeting : Text = initialGreeting;
    let version : Nat = 1;

    public func getGreeting() : Text {
      greeting
    };

    public func getVersion() : Nat {
      version
    };
  };
};
