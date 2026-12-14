# Maple tables index entries by arbitrary keys such as strings and support in-place updates.
scores := table(["ada" = 95, "lin" = 88, "sam" = 91]):
scores["lin"] := 92:

print(scores["lin"]); # 92
print(scores["ada"]); # 95
