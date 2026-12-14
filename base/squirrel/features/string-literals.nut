local greeting = "Hello, \"world\"\n";
local endsWithNewline = greeting[greeting.len() - 1] == '\n';
print(greeting);
print("len=" + greeting.len() + " lf=" + endsWithNewline + "\n");
