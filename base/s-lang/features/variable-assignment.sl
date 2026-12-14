% Reassigning a mutable local variable replaces its stored value
define compute_score()
{
   variable score = 10;
   score = score + 15;
   score = 40;
   return score;
}

vmessage("final score = %d", compute_score());
