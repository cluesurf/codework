#version 3.7;
// Parsed and rendered directly by povray without a separate compile step
#debug "Hello, Ada!\n"
camera { location <0, 0, -5> look_at <0, 0, 0> }
light_source { <2, 4, -5> color rgb <1, 1, 1> }
sphere { <0, 0, 0>, 1 pigment { color rgb <0.2, 0.7, 0.5> } }
