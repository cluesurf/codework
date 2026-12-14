[CCode (cname = "abs", cheader_filename = "stdlib.h")]
extern int32 c_abs (int32 value);

void main () {
    print ("%d %d\n", c_abs (-42), c_abs (17));
}
