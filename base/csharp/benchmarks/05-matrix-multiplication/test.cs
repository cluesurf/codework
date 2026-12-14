using System.Globalization;
using System.Text;

if (args.Length < 1)
{
    Console.Error.WriteLine("Usage: program <input_file>");
    return 1;
}

byte[] bytes = File.ReadAllBytes(args[0]);
int len = bytes.Length;
int pos = 0;

string? NextToken()
{
    while (pos < len)
    {
        byte c = bytes[pos];
        if (c != 32 && c != 9 && c != 10 && c != 13) break;
        pos++;
    }
    if (pos >= len) return null;
    int start = pos;
    while (pos < len)
    {
        byte c = bytes[pos];
        if (c == 32 || c == 9 || c == 10 || c == 13) break;
        pos++;
    }
    return Encoding.ASCII.GetString(bytes, start, pos - start);
}

string? nTok = NextToken();
if (nTok is null) return 1;
int n = int.Parse(nTok, CultureInfo.InvariantCulture);
int count = n * n;

var a = new double[count];
var b = new double[count];
for (int i = 0; i < count; i++)
{
    string? tok = NextToken();
    if (tok is null) return 1;
    a[i] = double.Parse(tok, CultureInfo.InvariantCulture);
}
for (int i = 0; i < count; i++)
{
    string? tok = NextToken();
    if (tok is null) return 1;
    b[i] = double.Parse(tok, CultureInfo.InvariantCulture);
}

double[] c = Code.Multiply(n, a, b);
MatrixSummary s = Code.Summarize(n, c);

Console.WriteLine($"size {s.Size}");
Console.WriteLine($"trace {Code.Fmt(s.Trace)}");
Console.WriteLine($"sum {Code.Fmt(s.Sum)}");
Console.WriteLine($"corners {Code.Fmt(s.First)} {Code.Fmt(s.Middle)} {Code.Fmt(s.Last)}");
return 0;
