proc cAbs(value: cint): cint {.importc: "abs", header: "<stdlib.h>".}

echo cAbs(-42)
echo cAbs(17)
