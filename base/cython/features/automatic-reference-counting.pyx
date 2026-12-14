# cython: language_level=3

log = []


cdef class TrackedBuffer:
    cdef str label

    def __cinit__(self, str label):
        self.label = label

    def __dealloc__(self):
        log.append(f"deinit:{self.label}")


first = TrackedBuffer("alpha")
second = first

first = None
assert log == []
print("after clearing first:", log)

second = None
assert log == ["deinit:alpha"]
print("after clearing second:", log)
