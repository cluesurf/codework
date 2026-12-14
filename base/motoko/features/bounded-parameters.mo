import Int "mo:base/Int";
import Order "mo:base/Order";
import Text "mo:base/Text";

type Ordered<T> = { compare : T -> Order.Order };

func largest<T <: Ordered<T>>(first : T, second : T) : T {
  switch (first.compare(second)) {
    case (#less) { second };
    case (#equal | #greater) { first };
  }
};

class OrderedInt(initial : Int) {
  public let value : Int = initial;
  public func compare(other : OrderedInt) : Order.Order { Int.compare(value, other.value) };
};

class OrderedText(initial : Text) {
  public let value : Text = initial;
  public func compare(other : OrderedText) : Order.Order { Text.compare(value, other.value) };
};

assert (largest<OrderedInt>(OrderedInt(7), OrderedInt(12)).value == 12);
assert (largest<OrderedText>(OrderedText("apple"), OrderedText("pear")).value == "pear");
// type Token = { id : Nat }; // largest(tokenA, tokenB) rejected: Token </: Ordered<Token>
