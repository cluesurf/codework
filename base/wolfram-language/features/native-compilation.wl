(* Compile to native LLVM machine code with FunctionCompileExportObject
   and link a standalone binary via CCompilerDriver`:
   Needs["CCompilerDriver`"];
   FunctionCompileExportObject["hello.o", compiledGreet] *)
compiledGreet = FunctionCompile[
  Function[Typed[name, "String"],
    StringJoin["Hello, ", name, "!"]
  ]
];

Print[compiledGreet["Ada"]]; (* "Hello, Ada!" *)
