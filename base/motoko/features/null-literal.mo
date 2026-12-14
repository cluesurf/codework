let nickname : ?Text = null;

func displayName(name : ?Text) : Text {
  switch (name) {
    case (null) { "guest" };
    case (?present) { present };
  }
};

assert (displayName(nickname) == "guest");
assert (displayName(?"Ada") == "Ada");
assert (displayName(?"") == "");
