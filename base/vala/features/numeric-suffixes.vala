void main () {
    uint8 small = 255u;
    var wide = 1000LL;
    var ratio = 0.5f;

    print ("%lu %lu %lu\n", sizeof (uint8), sizeof (int64), sizeof (float));
    print ("%u %s %.1f\n", small, wide.to_string (), ratio);
}
