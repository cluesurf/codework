func describeAny(value : Any, format : () -> Text) : Text {
  ignore value;
  format()
};

// Every Motoko type is a subtype of Any without casting.
let heterogeneous : [Any] = [42, "ok", true];
let first = describeAny(42, func() : Text { "42" });
let second = describeAny("ok", func() : Text { "ok" });
let third = describeAny(true, func() : Text { "true" });

assert (heterogeneous.size() == 3);
assert (first == "42" and second == "ok" and third == "true");
