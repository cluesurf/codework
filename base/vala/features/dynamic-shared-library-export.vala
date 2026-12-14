// Build as a shared library exposing C symbol multiplyValues:
// valac -X -shared -X -fPIC -H mathlib.h -o libmathlib.so dynamic-shared-library-export.vala
[CCode (cname = "multiplyValues")]
public int32 multiply_values (int32 a, int32 b) {
    return a * b;
}
