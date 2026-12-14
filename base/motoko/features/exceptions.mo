import Error "mo:base/Error";
import Int "mo:base/Int";

actor PositiveParser {
  func parsePositive(text : Text) : async* Int {
    switch (Int.fromText(text)) {
      case (?value) {
        if (value > 0) {
          value
        } else {
          throw Error.reject("expected positive integer");
        }
      };
      case (null) {
        throw Error.reject("invalid integer");
      };
    }
  };

  public func safePositive(text : Text) : async Int {
    try {
      await* parsePositive(text)
    } catch (_) {
      0
    }
  };
};
