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

static string Fmt(double v)
{
    double normalized = Math.Abs(v) < 1e-12 ? 0.0 : v;
    return normalized.ToString("F6", CultureInfo.InvariantCulture);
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

var c = new double[count];
for (int i = 0; i < n; i++)
{
    int iRow = i * n;
    for (int k = 0; k < n; k++)
    {
        double aik = a[iRow + k];
        int kRow = k * n;
        for (int j = 0; j < n; j++)
        {
            c[iRow + j] += aik * b[kRow + j];
        }
    }
}

double trace = 0.0;
for (int i = 0; i < n; i++) trace += c[i * n + i];
double sum = 0.0;
for (int i = 0; i < count; i++) sum += c[i];
int mid = n / 2;

Console.WriteLine($"size {n}");
Console.WriteLine($"trace {Fmt(trace)}");
Console.WriteLine($"sum {Fmt(sum)}");
Console.WriteLine($"corners {Fmt(c[0])} {Fmt(c[mid * n + mid])} {Fmt(c[count - 1])}");
return 0;
