% Compile a source file into portable .slc bytecode and execute it on the S-Lang VM
private variable source_file = "hello.sl";
private variable fp = fopen(source_file, "w");
() = fputs("message(\"Hello, Ada!\");\n", fp);
() = fclose(fp);

byte_compile_file(source_file, 0);
() = evalfile("hello.slc");
