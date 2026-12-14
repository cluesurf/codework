[indent=4]

[CCode (cname = "abs", cheader_filename = "stdlib.h")]
extern def c_abs (value : int32) : int32

init
    print ("%d %d", c_abs (-42), c_abs (17))
