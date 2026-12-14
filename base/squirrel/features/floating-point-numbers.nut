function circleArea(radius) {
    return 3.141592653589793 * radius * radius;
}

local area = circleArea(2.5);
local posInf = 1.0 / 0.0;
local notNum = 0.0 / 0.0;
print(area + " inf=" + posInf + " nanDiff=" + (notNum != notNum) + "\n");
