pi:3.141592653589793
circleArea:{[radius] pi*radius*radius}

area:circleArea 2.5   / 19.634954084936208
posInf:1.0%0.0        / 0w (IEEE-754 Infinity)
notNum:0.0%0.0        / 0n (IEEE-754 NaN)
(area; posInf=0w; notNum~0n)
