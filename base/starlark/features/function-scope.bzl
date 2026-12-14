def pick_label(flag):
    if flag:
        label = "ready"
    else:
        label = None
    # label stays visible throughout pick_label after the if/else block ends.
    return label

print(pick_label(True))   # ready
print(pick_label(False))  # None
