[indent=4]

delegate Adder (x : int) : int

def make_adder (step : int) : Adder
    return def (x : int) : int
        return x + step

init
    add_five : Adder = make_adder (5)
    print ("%d", add_five (7))
