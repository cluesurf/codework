using System;

static TrafficLight NextLight(TrafficLight light) => light switch
{
    TrafficLight.Red => TrafficLight.Green,
    TrafficLight.Green => TrafficLight.Yellow,
    TrafficLight.Yellow => TrafficLight.Red,
    _ => throw new ArgumentOutOfRangeException(nameof(light)),
};

Console.WriteLine(NextLight(TrafficLight.Red));
Console.WriteLine(NextLight(TrafficLight.Green));
Console.WriteLine(NextLight(TrafficLight.Yellow));

enum TrafficLight { Red, Yellow, Green }
