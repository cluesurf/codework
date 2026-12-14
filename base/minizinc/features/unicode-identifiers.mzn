% MiniZinc accepts non-ASCII Unicode letters via quoted identifiers.
float: 'π' = 3.14159;

function float: circle_area(float: radius) =
  let {
    float: 'δ' = radius * radius;
  } in 'π' * 'δ';

float: area_two = circle_area(2.0);
float: area_one = circle_area(1.0);

solve satisfy;
output [
  "circle_area(2.0) = ", show(area_two), "\n",
  "circle_area(1.0) = ", show(area_one), "\n"
];
