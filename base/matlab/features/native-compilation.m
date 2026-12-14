% Compile to a standalone native binary with MATLAB Compiler (mcc -m hello.m)
% or MATLAB Coder (codegen -config:exe hello.m):
function hello() %#codegen
    fprintf("Hello, Ada!\n");
end
