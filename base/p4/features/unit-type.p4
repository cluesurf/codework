#include <core.p4>

struct Unit {}

const Unit UNIT = {};

Unit recordPing() {
    return UNIT;
}

bool verifyUnit() {
    Unit done = recordPing();
    return done == UNIT; // true
}
