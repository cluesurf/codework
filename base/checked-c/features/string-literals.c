#include <stdchecked.h>
#include <stdio.h>
#include <string.h>

int main(void) {
    nt_array_ptr<const char> greeting = "Hello, \"world\"\n";
    size_t len = strlen(greeting);
    printf("len=%zu ends_with_lf=%d\n", len, greeting[len - 1] == '\n');
    return 0;
}
