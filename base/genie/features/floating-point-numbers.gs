[indent=4]

def circle_area (radius : double) : double
    return 3.141592653589793 * radius * radius

init
    area : double = circle_area (2.5)
    inf_val : double = 1.0 / 0.0
    nan_val : double = 0.0 / 0.0
    print ("area=%.6f inf=%s nan=%s", area, inf_val.is_infinity ().to_string (), (nan_val != nan_val).to_string ())
