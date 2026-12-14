import Char "mo:base/Char";
import Iter "mo:base/Iter";
import Text "mo:base/Text";

// Pure Motoko modules have no ambient filesystem, clock, or network primitives.
module {
  func toAsciiLower(ch : Char) : Char {
    let code : Nat32 = Char.toNat32(ch);
    if (code >= 65 and code <= 90) {
      Char.fromNat32(code + 32)
    } else {
      ch
    }
  };

  public func normalizeName(input : Text) : Text {
    let trimmed : Text = Text.trim(input, #char(' '));
    Text.fromIter(Iter.map<Char, Char>(trimmed.chars(), toAsciiLower))
  };

  public func verify() : Bool {
    normalizeName(" Ada ") == "ada"
  };
};
