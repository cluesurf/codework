#define MAX_VALUE(a, b) IIf(((a) > (b)), (a), (b))

Dim As Integer first = MAX_VALUE(10, 25)
Dim As Integer second = MAX_VALUE(3 + 4, 6)
Print first, second
