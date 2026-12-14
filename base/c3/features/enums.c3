module enums_demo;

import std::io;

enum TrafficLight
{
	RED,
	YELLOW,
	GREEN,
}

fn TrafficLight next_light(TrafficLight light)
{
	switch (light)
	{
		case RED: return GREEN;
		case GREEN: return YELLOW;
		case YELLOW: return RED;
	}
}

fn void main()
{
	TrafficLight light = RED;
	light = next_light(light);
	io::printfn("next=%d after=%d", (int)light, (int)next_light(light));
}
