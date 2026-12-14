log = []


class TrackedBuffer:
    def __init__(self, label):
        self.label = label

    def __del__(self):
        log.append(f"deinit:{self.label}")


first = TrackedBuffer("alpha")
second = first

first = None
assert log == []

second = None
assert log == ["deinit:alpha"]
print(log)
