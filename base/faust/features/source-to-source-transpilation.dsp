// Transpile FAUST source into readable target code (C, C++, Rust, or JavaScript):
//   faust -lang c -cn GreetDsp source-to-source-transpilation.dsp -o greet.c
declare name "GreetDsp";
declare description "Hello, Ada!";

greetGain(level) = float(level) * 2.0;

// Emits a clean `computeGreetDsp` sample loop computing 42.0 on the target runtime
process = greetGain(21.0);
