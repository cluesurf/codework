% Transpile typed MATLAB to ANSI C/C++ with MATLAB Coder:
% codegen -config:lib greet.m -args {coder.typeof(' ', [1, 64], [0, 1])}
function message = greet(name) %#codegen
    arguments
        name (1,:) char
    end
    message = ['Hello, ', name, '!'];
end
