// Compile, link, and call a C library wrapper via Scilab's dynamic FFI
c_code = [
    "#include <stdlib.h>"
    "void c_abs(int *x, int *out) { *out = abs(*x); }"
];
mputl(c_code, TMPDIR + "/c_abs.c");
ilib_for_link("c_abs", "c_abs.c", [], "c", "", TMPDIR + "/loader.sce");
exec(TMPDIR + "/loader.sce", -1);

r1 = call("c_abs", -42, 1, "i", "out", [1, 1], 2, "i");
r2 = call("c_abs", 17, 1, "i", "out", [1, 1], 2, "i");
disp([r1, r2]); // 42  17
