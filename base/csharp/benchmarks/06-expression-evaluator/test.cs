using System.Text;

if (args.Length < 1)
{
    Console.Error.WriteLine("Usage: program <input_file>");
    return 1;
}

string[] lines = File.ReadAllLines(args[0], Encoding.UTF8);
var sb = new StringBuilder();
bool first = true;

foreach (string raw in lines)
{
    string line = raw.Trim();
    if (line.Length == 0 || line[0] == '#') continue;
    if (!first) sb.Append('\n');
    first = false;
    sb.Append(Code.EvaluateLine(line));
}

Console.WriteLine(sb.ToString());
return 0;
