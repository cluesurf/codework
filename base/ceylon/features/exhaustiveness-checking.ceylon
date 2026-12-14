abstract class TrafficLight() of red | yellow | green {}
object red extends TrafficLight() {}
object yellow extends TrafficLight() {}
object green extends TrafficLight() {}

TrafficLight nextLight(TrafficLight light)
        => switch (light)
           case (red) green
           case (green) yellow
           case (yellow) red;

shared void run() {
    print(nextLight(red));
    print(nextLight(green));
    print(nextLight(yellow));
}
