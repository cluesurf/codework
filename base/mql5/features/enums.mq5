enum TrafficLight { Red, Yellow, Green };

TrafficLight NextLight(TrafficLight light) {
   switch (light) {
      case Red:    return Green;
      case Green:  return Yellow;
      default:     return Red;
   }
}

void OnStart() {
   Print(EnumToString(NextLight(Red)));
}
