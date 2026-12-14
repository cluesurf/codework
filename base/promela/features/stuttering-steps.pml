byte count = 0;

active proctype StutterCounter() {
  do
  :: count < 3 -> count++
  :: true -> skip // stuttering step leaving count unchanged
  od;
}

ltl bounded_count { [] (count <= 3) }
