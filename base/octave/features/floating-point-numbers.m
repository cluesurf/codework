circleArea = @(radius) 3.141592653589793 * radius * radius;

area = circleArea(2.5);
posInf = 1.0 / 0.0;
notNum = 0.0 / 0.0;
printf("area=%.15f inf=%d nanNeq=%d\n", area, isinf(posInf), notNum ~= notNum);
