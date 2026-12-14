import Nat "mo:base/Nat";

type Codec = { encode : Nat -> Text };

module DecCodec {
  public func encode(value : Nat) : Text { Nat.toText(value) };
};

module HexCodec {
  let digits : [Text] = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "a", "b", "c", "d", "e", "f"];
  public func encode(value : Nat) : Text {
    if (value == 0) { return "0" };
    var remaining : Nat = value;
    var result : Text = "";
    while (remaining > 0) {
      result := digits[remaining % 16] # result;
      remaining := remaining / 16;
    };
    result
  };
};

func runCodec(useHex : Bool, value : Nat) : Text {
  let codec : Codec = if (useHex) { HexCodec } else { DecCodec };
  codec.encode(value)
};

assert (runCodec(false, 255) == "255");
assert (runCodec(true, 255) == "ff");
