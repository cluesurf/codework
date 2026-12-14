init python:
    values = [10, 20, 30]
    snapshot = tuple(values)
    total = sum(snapshot)
    values.append(40)

label start:
    "Snapshot sum: [total], updated count: [len(values)]"
    return
