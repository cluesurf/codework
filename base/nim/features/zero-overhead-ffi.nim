proc cHypot(x, y: cdouble): cdouble {.importc: "hypot", header: "<math.h>".}

echo cHypot(3.0, 4.0)
echo cHypot(5.0, 12.0)
