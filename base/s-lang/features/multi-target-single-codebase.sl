% One .sl module runs unchanged in standalone slsh, byte-compiled .slc, and embedded C hosts
define greet(name)
{
   return "Hello, " + name + "!";
}

% Standalone shell execution and embedded host calls share the exact same symbol
vmessage("slsh:   %s", greet("Ada"));
vmessage("c_host: %s", eval("greet(\"Ada\")"));
