void main () {
    int8 small = 127;
    uint16 port = 65535;
    int64 counter = 1000000000000LL;

    assert (small == int8.MAX);
    assert (port == uint16.MAX);

    print ("int8=%d (%lu byte)\n", small, sizeof (int8));
    print ("uint16=%u (%lu bytes)\n", port, sizeof (uint16));
    print ("int64=%s (%lu bytes)\n", counter.to_string (), sizeof (int64));
}
