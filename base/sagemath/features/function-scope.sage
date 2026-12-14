# Assignments inside an if-block bind in the enclosing function scope.
def pick_label(flag):
    if flag:
        label = "ready"
    try:
        return label
    except UnboundLocalError:
        return None


assert pick_label(True) == "ready"
assert pick_label(False) is None
print(pick_label(True), pick_label(False))
