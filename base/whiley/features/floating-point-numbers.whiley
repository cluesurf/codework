// Whiley models exact real arithmetic with scaled decimals or backend floats
constant PI_NUM is 3141592653589793
constant PI_DEN is 1000000000000000

function circleAreaScaled(int radiusTenths) -> (int):
    // Area for radius = 2.5 (25 tenths) scaled by 10^17
    return PI_NUM * radiusTenths * radiusTenths

public export method test():
    int scaled = circleAreaScaled(25)
    assume scaled == 1963495408493620625
