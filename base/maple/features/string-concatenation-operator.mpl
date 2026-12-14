# The || operator concatenates strings; parenthesize a left-hand variable name so it evaluates.
first := "Ada":
last := "Lovelace":

full_name := (first) || " " || last:
version_tag := "v" || "2":

print(full_name);   # "Ada Lovelace"
print(version_tag); # "v2"
