U8 *greeting = "Hello, \"world\"\n";
I64 len = StrLen(greeting);
Bool ends_lf = (greeting[len - 1] == '\n');

"%s", greeting;
"len=%d lf=%d\n", len, ends_lf;
