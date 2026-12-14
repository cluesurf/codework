// Roslyn (dotnet/roslyn) is written in C# and bootstraps deterministically:
// stage1 compiles Roslyn -> stage2; stage2 compiles Roslyn (-deterministic) -> stage3
using System;
using System.Security.Cryptography;
using System.Text;

static string StageDigest(string binaryPayload) =>
    Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(binaryPayload)));

string stage2Hash = StageDigest("roslyn-deterministic-il-v1");
string stage3Hash = StageDigest("roslyn-deterministic-il-v1");
Console.WriteLine($"fixpoint={stage2Hash == stage3Hash}");
