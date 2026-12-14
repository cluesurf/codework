% MiniZinc represents an absent optional value with the `<>` literal.
opt string: nickname = <>;
opt string: active_name = "Ada";

function string: display_name(opt string: value) =
  if absent(value) then "guest" else deopt(value) endif;

constraint assert(display_name(nickname) == "guest", "absent value should yield guest");
constraint assert(display_name(active_name) == "Ada", "present value should unwrap");

solve satisfy;
output [
  "display_name(<>) = ", display_name(nickname), "\n",
  "display_name(\"Ada\") = ", display_name(active_name), "\n"
];
