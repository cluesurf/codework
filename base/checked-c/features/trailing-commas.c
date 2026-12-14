#include <stdchecked.h>
#include <stdio.h>

const char *colors _Checked[3] = {
    "red",
    "green",
    "blue",
};

// Checked C allows trailing commas in initializer and enum lists
void join_two(nt_array_ptr<const char> first, nt_array_ptr<const char> second) {
    printf("%s-%s\n", first, second);
}

int main(void) {
    join_two(colors[0], colors[2]);
    return 0;
}
