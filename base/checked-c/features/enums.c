#include <stdchecked.h>
#include <stdio.h>

enum TrafficLight { RED, YELLOW, GREEN };

enum TrafficLight next_light(enum TrafficLight light) _Checked {
    switch (light) {
        case RED:    return GREEN;
        case GREEN:  return YELLOW;
        case YELLOW: return RED;
    }
    return RED;
}

int main(void) {
    printf("%d\n", next_light(RED));
    return 0;
}
