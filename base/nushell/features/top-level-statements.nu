# Nushell executes file-level statements from top to bottom
# with no enclosing class or required `main` entry function.
let total = 6 * 7
let verified = ($total == 42)

print $total
print $verified
