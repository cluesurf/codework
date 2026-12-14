typedef struct {
  unsigned version  : 3;
  unsigned priority : 2;
  unsigned active   : 1;
} PacketFlags;
/*@ assigns \nothing;
  @ ensures \result == 5;
  @*/
unsigned inspect_flags(void) {
  PacketFlags f = { .version = 5, .priority = 3, .active = 1 };
  //@ assert f.version == 5 && f.priority == 3 && f.active == 1;
  return f.version;
}
