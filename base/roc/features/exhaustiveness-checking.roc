module [TrafficLight, next_light]

TrafficLight : [Red, Yellow, Green]

# No wildcard fallback: omitting any variant triggers a compile-time error.
next_light : TrafficLight -> TrafficLight
next_light = |light|
    when light is
        Red -> Green
        Green -> Yellow
        Yellow -> Red

expect next_light(Red) == Green
expect next_light(Green) == Yellow
expect next_light(Yellow) == Red
