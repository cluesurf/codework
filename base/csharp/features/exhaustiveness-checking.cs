using System;

// Roslyn checks named enum members in switch expressions (warning CS8509 if any case is missing).
#pragma warning disable CS8524
static TrafficLight NextLight(TrafficLight light) => light switch
{
    TrafficLight.Red => TrafficLight.Green,
    TrafficLight.Green => TrafficLight.Yellow,
    TrafficLight.Yellow => TrafficLight.Red,
};
#pragma warning restore CS8524

Console.WriteLine(NextLight(TrafficLight.Red));
Console.WriteLine(NextLight(TrafficLight.Green));
Console.WriteLine(NextLight(TrafficLight.Yellow));

enum TrafficLight { Red, Yellow, Green }
