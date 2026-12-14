[indent=4]

base_value : int = 10

def add_base (x : int) : int
    return x + base_value

def run_caller () : int
    base_value : int = 100
    assert (base_value == 100)
    return add_base (5)

init
    print ("%d", run_caller ())
