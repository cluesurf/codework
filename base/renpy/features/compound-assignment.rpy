init python:
    call_counter = 0

    def bump_slot(counts, get_index):
        counts[get_index()] += 5

    def next_index():
        global call_counter
        call_counter += 1
        return 1

label start:
    $ counts = [10, 20, 30]
    $ bump_slot(counts, next_index)
    "Slot 1 is [counts[1]] after [call_counter] call."
    return
