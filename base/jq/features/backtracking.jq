def color:
  "red", "green", "blue";

def allowed:
  select(. == "blue");

first(color | allowed)
