// Bind an external C shared library plugin exposing libc abs(int)
program libc_abs, plugin using("libc_abs.plugin")

clear
input long value
-42
17
end
plugin call libc_abs value
list value, noobs
