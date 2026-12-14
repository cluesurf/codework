import threading


def threaded_sum(left: list[int], right: list[int]) -> int:
    slots = [0, 0]

    def worker(index: int, values: list[int]) -> None:
        slots[index] = sum(values)

    first = threading.Thread(target=worker, args=(0, left))
    second = threading.Thread(target=worker, args=(1, right))
    first.start()
    second.start()
    first.join()
    second.join()
    return slots[0] + slots[1]


print(threaded_sum([1, 2, 3], [4, 5, 6]))
