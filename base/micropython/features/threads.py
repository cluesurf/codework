import _thread


def threaded_sum(left_items, right_items):
    slots = [0, 0]
    done_left = _thread.allocate_lock()
    done_right = _thread.allocate_lock()
    done_left.acquire()
    done_right.acquire()

    def worker(index, items, done_lock):
        slots[index] = sum(items)
        done_lock.release()

    _thread.start_new_thread(worker, (0, left_items, done_left))
    _thread.start_new_thread(worker, (1, right_items, done_right))
    done_left.acquire()
    done_right.acquire()
    return slots[0] + slots[1]


print(threaded_sum([1, 2, 3], [4, 5, 6]))
