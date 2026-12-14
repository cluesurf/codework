# CodeGeneration:-C emits standalone C source that compiles to a native binary:
#   cc -O2 hello.c -o hello && ./hello
Hello := proc()
    printf("Hello, Ada!\n");
    return 0;
end proc:

c_source := CodeGeneration:-C(Hello, output = string):
print(c_source);
Hello():
