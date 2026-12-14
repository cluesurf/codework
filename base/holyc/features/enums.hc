enum TrafficLight
{
  RED,
  YELLOW,
  GREEN
};

I64 NextLight(I64 light)
{
  switch (light) {
    case RED:    return GREEN;
    case GREEN:  return YELLOW;
    default:     return RED;
  }
}

"%d -> %d\n", RED, NextLight(RED);
