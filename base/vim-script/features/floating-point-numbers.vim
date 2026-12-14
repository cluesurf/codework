vim9script

def CircleArea(radius: float): float
    return 3.141592653589793 * radius * radius
enddef

const area = CircleArea(2.5)
const infVal = 1.0 / 0.0
const nanVal = 0.0 / 0.0
echo [area, infVal, isnan(nanVal), nanVal == nanVal]
