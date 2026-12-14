[indent=4]

delegate IndexFn () : int

call_counter : int = 0

def next_index () : int
    call_counter += 1
    return 1

def bump_slot (counts : array of int, get_index : IndexFn)
    counts[get_index ()] += 5

init
    counts : array of int = {10, 10, 10}
    bump_slot (counts, next_index)
    print ("slot=%d calls=%d", counts[1], call_counter)
