[indent=4]

def positive_ratio (numerator : double, denominator : double) : double
    assert (denominator > 0.0)
    return numerator / denominator

init
    print ("%.2f", positive_ratio (15.0, 4.0))
