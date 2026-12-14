% Double-quoted string scalars concatenate directly with '+'
first = "Ada";
last = "Lovelace";
full_name = first + " " + last;
version = "v" + "2";

assert(full_name == "Ada Lovelace");
assert(version == "v2");
