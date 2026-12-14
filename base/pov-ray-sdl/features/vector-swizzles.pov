#version 3.7;
#declare Color = <1.0, 0.5, 0.25, 1.0>;
#declare Swapped = <Color.blue, Color.green, Color.red>;
#declare Color = <0.0, 1.0, Color.z, Color.t>;
#debug concat("swapped=<", vstr(3, Swapped, ", ", 0, 2), ">\n")
#debug concat("updated=<", vstr(4, Color, ", ", 0, 2), ">\n")
