func codeFor(color : { #red; #blue }) : Nat {
  switch (color) {
    case (#red) { 1 };
    case (#blue) { 2 };
  }
};

func wideHandler(color : { #red; #blue; #green }) : Text {
  switch (color) {
    case (#red) { "warm" };
    case (#blue) { "cool" };
    case (#green) { "fresh" };
  }
};

let narrow : { #red; #blue } = #blue;
assert (codeFor(#red) == 1);
assert (wideHandler(narrow) == "cool");
