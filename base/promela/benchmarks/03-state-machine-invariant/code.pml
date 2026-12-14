bool flag[2];
byte turn = 0;
bool in_cs[2];

proctype worker(byte id) {
  byte other = 1 - id;
  byte rounds = 0;
  do
  :: rounds < 3 ->
       flag[id] = true;
       turn = other;
       (!flag[other] || turn == id);
       in_cs[id] = true;
       assert(!(in_cs[0] && in_cs[1]));
       in_cs[id] = false;
       flag[id] = false;
       rounds = rounds + 1
  :: rounds >= 3 -> break
  od
}
