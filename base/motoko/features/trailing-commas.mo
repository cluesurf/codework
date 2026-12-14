let colors : [Text] = [
  "red",
  "green",
  "blue",
];

func joinTwo(
  first : Text,
  second : Text,
) : Text {
  first # "-" # second
};

assert (colors.size() == 3);
assert (joinTwo("red", "blue",) == "red-blue");
