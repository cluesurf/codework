#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

void OnStart() {
   int first = MAX_VALUE(10, 25);
   int second = MAX_VALUE(3 + 4, 6);
   Print(first, " ", second);
}
