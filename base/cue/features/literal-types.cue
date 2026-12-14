// Disjunctions of exact string literals restrict a field to a closed set of allowed values.
#Direction: "north" | "south" | "east" | "west"

#Step: {
	direction: #Direction
	delta:     [int, int]
	if direction == "north" {delta: [0, 1]}
	if direction == "south" {delta: [0, -1]}
	if direction == "east"  {delta: [1, 0]}
	if direction == "west"  {delta: [-1, 0]}
}

northStep: (#Step & {direction: "north"}).delta // [0, 1]
