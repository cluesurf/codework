% Interactive MATLAB Command Window session persists bindings across prompts:
% >> x = 21;
% >> x * 2
% ans =
%     42
x = 21;
result = x * 2;
assert(result == 42);
disp(result);
