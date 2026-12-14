import HashMap "mo:base/HashMap";
import Text "mo:base/Text";

let scores = HashMap.HashMap<Text, Nat>(4, Text.equal, Text.hash);
scores.put("ada", 95);
scores.put("lin", 88);
scores.put("sam", 91);
scores.put("lin", 92);

assert (scores.get("lin") == ?92);
assert (scores.get("ada") == ?95);
