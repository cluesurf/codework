let code_for : forall r. [| 'Red, 'Blue; r |] -> Number = match {
  'Red => 1,
  'Blue => 2,
  _ => 0,
}
in
let wide_handler : [| 'Red, 'Blue, 'Green |] -> String = match {
  'Red => "warm",
  'Blue => "cool",
  'Green => "fresh",
}
in
let primary : forall r. [| 'Red, 'Blue; r |] = 'Blue in
{
  red_code = code_for 'Red,
  blue_mood = wide_handler primary,
}
