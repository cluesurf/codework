// Compile to portable bytecode via: sq -c -o hello.cnut hello.nut && sq hello.cnut
local fn = compilestring("print(\"Hello, Ada!\\n\");");
writeclosuretofile("hello.cnut", fn);
local loaded = loadfile("hello.cnut");
loaded();
