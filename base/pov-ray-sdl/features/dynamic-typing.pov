#version 3.7;
#declare Slot = 10;
#declare NumSum = Slot + 5;
#undef Slot
#declare Slot = "ten";
#declare StrLen = strlen(Slot);
#debug concat(str(NumSum, 0, 0), " ", str(StrLen, 0, 0), "\n")
