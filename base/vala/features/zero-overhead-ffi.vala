// Compile with: valac -X -lm zero-overhead-ffi.vala
[CCode (cname = "hypot", cheader_filename = "math.h")]
extern double c_hypot (double x, double y);

void main () {
    print ("%.1f %.1f\n", c_hypot (3.0, 4.0), c_hypot (5.0, 12.0));
}
