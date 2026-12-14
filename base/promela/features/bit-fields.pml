typedef PacketFlags {
  unsigned version : 3;
  unsigned priority : 2;
  unsigned active : 1;
};

init {
  PacketFlags pkt;
  pkt.version = 5;
  pkt.priority = 3;
  pkt.active = 1;
  assert(pkt.version == 5 && pkt.priority == 3 && pkt.active == 1);
}
