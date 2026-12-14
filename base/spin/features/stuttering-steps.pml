int count = 0;

ltl nonNegative { [] (count >= 0) }

active proctype Counter() {
  do
  :: count < 10 -> count++
  :: skip // stuttering step leaves count unchanged
  od
}
