my Int $mask-a = 0b1100;
my Int $mask-b = 0b1010;

say $mask-a +& $mask-b;
say $mask-a +| $mask-b;
say $mask-a +^ $mask-b;
say (+^$mask-a) +& 0b1111;
