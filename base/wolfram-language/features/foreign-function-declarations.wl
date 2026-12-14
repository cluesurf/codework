(* ForeignFunctionLoad binds external C library symbols via libffi *)
libc = Switch[$OperatingSystem,
  "MacOSX", "libSystem.B.dylib",
  "Windows", "ucrtbase.dll",
  _, "libc.so.6"
];

cAbs = ForeignFunctionLoad[libc, "abs", {"CInt"} -> "CInt"];

Print[cAbs[-42]]; (* 42 *)
Print[cAbs[17]];  (* 17 *)
