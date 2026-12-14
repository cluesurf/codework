U8 *label = "pi";
F64 value = 3.14159;
U8 *row = MStrPrint("%-6s %.2f", label, value);

"%s\n", row;
Free(row);
