init python:
    release_log = []

    class TrackedBuffer:
        def __init__(self, label):
            self.label = label
        def __del__(self):
            release_log.append(self.label)

    first = TrackedBuffer("alpha")
    second = first
    first = None
    alive_after_first = len(release_log) == 0
    second = None

label start:
    "Alive after first cleared: [alive_after_first], log: [release_log]"
    return
