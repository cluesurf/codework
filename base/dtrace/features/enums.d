/* Enumerated state machine cycling RED -> GREEN -> YELLOW -> RED */
enum TrafficLight {
    RED = 0,
    YELLOW = 1,
    GREEN = 2
};

BEGIN
{
    enum TrafficLight light = RED;
    enum TrafficLight next = (light == RED) ? GREEN
                           : (light == GREEN) ? YELLOW
                           : RED;

    printf("current=%d next=%d\n", light, next);
    exit(0);
}
