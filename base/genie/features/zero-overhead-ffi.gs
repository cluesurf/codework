[indent=4]

[CCode (cname = "hypot", cheader_filename = "math.h")]
extern def c_hypot (x : double, y : double) : double

init
    print ("%.1f", c_hypot (3.0, 4.0))
