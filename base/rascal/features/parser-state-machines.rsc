module PacketParser

data State = startState() | parseIpv4() | acceptState();
data Packet = packet(int etherType, str payload);

list[str] parsePacket(Packet pkt) {
    State st = startState();
    list[str] trace = [];
    while (st != acceptState()) {
        switch (st) {
            case startState(): { trace += ["eth"]; st = pkt.etherType == 0x0800 ? parseIpv4() : acceptState(); }
            case parseIpv4(): { trace += ["ipv4"]; st = acceptState(); }
        }
    }
    return trace + ["accept"];
}
