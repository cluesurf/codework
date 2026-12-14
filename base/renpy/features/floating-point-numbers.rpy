init python:
    import math

    def circle_area(radius):
        return 3.141592653589793 * radius * radius

label start:
    $ area = circle_area(2.5)
    $ pos_inf = math.inf
    $ nan_val = math.nan
    $ nan_unequal = (nan_val != nan_val)
    "Area=[area], Inf=[pos_inf], NaN!=NaN=[nan_unequal]"
    return
