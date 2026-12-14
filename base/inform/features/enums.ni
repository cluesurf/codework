"Enums"

The Intersection is a room.

Traffic light is a kind of value.
The traffic lights are red, yellow, and green.

To decide which traffic light is next light after (light - a traffic light):
	if light is:
		-- red: decide on green;
		-- green: decide on yellow;
		-- otherwise: decide on red.

When play begins:
	say "red -> [next light after red][line break]";
	say "green -> [next light after green][line break]";
	say "yellow -> [next light after yellow][line break]".
