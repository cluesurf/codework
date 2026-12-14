// Compile directly to a standalone native binary via C++ or LLVM backend:
//   faust -lang cpp -a minimal.cpp native-compilation.dsp -o hello.cpp
declare name "Hello, Ada!";
declare version "1.0.0";

import("stdfaust.lib");

// Self-contained 440 Hz tone generator compiled to native machine code
frequency = 440.0;
gain = 0.25;

process = os.osc(frequency) * gain;
