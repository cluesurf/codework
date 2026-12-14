def pick_label(flag: bool) -> str | None:
    if flag:
        label = "ready"
    try:
        return label
    except UnboundLocalError:
        return None


print(pick_label(True))
print(pick_label(False))
