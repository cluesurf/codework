comment Standalone POP-2 entry function compiled into a native image;
function hello_main;
  pr('Hello, Ada!\n')
end;

syssave('hello', hello_main);
