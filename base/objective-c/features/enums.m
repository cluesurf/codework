#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, TrafficLight) {
    TrafficLightRed,
    TrafficLightYellow,
    TrafficLightGreen
};

static TrafficLight nextLight(TrafficLight light) {
    switch (light) {
        case TrafficLightRed: return TrafficLightGreen;
        case TrafficLightGreen: return TrafficLightYellow;
        case TrafficLightYellow: return TrafficLightRed;
    }
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld %ld\n",
               (long)nextLight(TrafficLightRed),
               (long)nextLight(TrafficLightGreen),
               (long)nextLight(TrafficLightYellow));
    }
    return 0;
}
