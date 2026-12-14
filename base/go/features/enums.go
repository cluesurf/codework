package main

import "fmt"

type TrafficLight int

const (
	Red TrafficLight = iota
	Yellow
	Green
)

func (light TrafficLight) String() string { return [3]string{"Red", "Yellow", "Green"}[light] }

func nextLight(light TrafficLight) TrafficLight {
	switch light {
	case Red:
		return Green
	case Green:
		return Yellow
	default:
		return Red
	}
}

func main() {
	fmt.Println(nextLight(Red), nextLight(Green), nextLight(Yellow))
}
