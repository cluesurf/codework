% Strided range array [start:stop:step] selects every second element
define every_second(numbers)
{
   return numbers[[1:6:2]];
}

variable picked = every_second([0, 1, 2, 3, 4, 5, 6, 7]);
vmessage("picked = [%d, %d, %d]", picked[0], picked[1], picked[2]);
