using System;
using System.Threading;
using System.Threading.Tasks;

var requestId = new AsyncLocal<string>();
string ReadRequestId() => requestId.Value ?? "none";

Task<string> scoped = Task.Run(async () =>
{
    requestId.Value = "req-42";
    return await Task.Run(ReadRequestId);
});
Task<string> sibling = Task.Run(ReadRequestId);

Console.WriteLine($"child={await scoped}, sibling={await sibling}");
