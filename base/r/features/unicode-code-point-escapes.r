badge <- "\u03bb \U0001f680"
scalars <- utf8ToInt(badge)

cat(badge, "\n", sep = "")
print(sprintf("0x%04X", scalars))
