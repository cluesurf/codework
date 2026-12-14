% Interactive slsh REPL evaluates statements top-to-bottom while retaining session bindings
% slsh> x = 21;
% slsh> x * 2;
eval("variable x = 21;");
variable doubled = eval("x * 2;");
vmessage("x * 2 = %d", doubled);
