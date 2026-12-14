import Nat "mo:base/Nat";

func formatSummary(entry : { name : Text; score : Nat }) : Text {
  entry.name # ": " # Nat.toText(entry.score)
};

let summary : Text = formatSummary({ name = "Ada"; score = 95 });
assert (summary == "Ada: 95");
