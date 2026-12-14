% Nullable `opt string` values require an `occurs` check before unwrapping with `deopt`.
function opt string: find_nick(int: user_id) =
  if user_id == 1 then "ada" else <> endif;

function int: nick_length(int: user_id) =
  let {
    opt string: nick = find_nick(user_id);
  } in if occurs(nick) then string_length(deopt(nick)) else 0 endif;

constraint assert(nick_length(1) == 3, "expected length 3 for id 1");
constraint assert(nick_length(9) == 0, "expected length 0 for absent id 9");

solve satisfy;
output [
  "nick_length(1) = ", show(nick_length(1)), "\n",
  "nick_length(9) = ", show(nick_length(9)), "\n"
];
