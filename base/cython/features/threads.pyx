# cython: language_level=3, boundscheck=False, wraparound=False
import threading
from array import array

cdef long sum_contiguous(const long[::1] values) noexcept nogil:
    cdef Py_ssize_t index
    cdef long total = 0
    for index in range(values.shape[0]):
        total += values[index]
    return total

def threaded_sum(list left, list right):
    slots = [0, 0]
    def worker(int slot_index, object buffer):
        cdef const long[::1] view = buffer
        cdef long partial
        with nogil:
            partial = sum_contiguous(view)
        slots[slot_index] = partial
    first = threading.Thread(target=worker, args=(0, array("l", left)))
    second = threading.Thread(target=worker, args=(1, array("l", right)))
    first.start()
    second.start()
    first.join()
    second.join()
    return slots[0] + slots[1]

print(threaded_sum([1, 2, 3], [4, 5, 6]))
