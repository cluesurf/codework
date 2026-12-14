bool flag[2];
byte turn = 0;
bool in_cs[2];

active [2] proctype proc() {
  byte id = _pid;
  byte other = 1 - id;
  do
  :: flag[id] = true;
     turn = other;
     (!flag[other] || turn == id);
     in_cs[id] = true;
     in_cs[id] = false;
     flag[id] = false
  od
}
