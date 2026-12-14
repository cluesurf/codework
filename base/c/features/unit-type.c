#include <stdbool.h>
#include <stdio.h>

// C uses void for no-value returns; a single-value enum models a storable unit.
typedef enum { UNIT = 0 } Unit;

static Unit recordPing(void) {
    return UNIT;
}

static bool verifyUnit(void) {
    Unit done = recordPing();
    return done == UNIT;
}

int main(void) {
    printf("%s\n", verifyUnit() ? "true" : "false");
    return 0;
}
