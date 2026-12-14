#import "msvcrt.dll"
   int abs(int value);
#import

void OnStart() {
   Print(abs(-42), " ", abs(17));
}
