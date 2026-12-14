def pick_label(flag):
    if flag:
        label = "ready"
    try:
        return label
    except NameError:
        return None


print(pick_label(True))
print(pick_label(False))
