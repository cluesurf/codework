<?php

declare(strict_types=1);

enum TrafficLight
{
    case Red;
    case Yellow;
    case Green;
}

function nextLight(TrafficLight $light): TrafficLight
{
    return match ($light) {
        TrafficLight::Red => TrafficLight::Green,
        TrafficLight::Green => TrafficLight::Yellow,
        TrafficLight::Yellow => TrafficLight::Red,
    };
}

echo nextLight(TrafficLight::Red)->name . PHP_EOL;
echo nextLight(TrafficLight::Green)->name . PHP_EOL;
echo nextLight(TrafficLight::Yellow)->name . PHP_EOL;
