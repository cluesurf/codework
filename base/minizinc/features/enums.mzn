% Enumerated types restrict values to a closed finite set of named alternatives.
enum TrafficLight = { Red, Yellow, Green };

function TrafficLight: next_light(TrafficLight: light) =
  if light == Red then Green
  elseif light == Green then Yellow
  else Red
  endif;

constraint assert(next_light(Red) == Green, "Red -> Green");
constraint assert(next_light(Green) == Yellow, "Green -> Yellow");
constraint assert(next_light(Yellow) == Red, "Yellow -> Red");

solve satisfy;
output [
  "next_light(Red) = ", show(next_light(Red)), "\n",
  "next_light(Green) = ", show(next_light(Green)), "\n",
  "next_light(Yellow) = ", show(next_light(Yellow)), "\n"
];
