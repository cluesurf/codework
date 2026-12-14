using System;
using System.Threading.Channels;
using System.Threading.Tasks;

var channel = Channel.CreateUnbounded<int>();
Task producer = Task.Run(async () => await channel.Writer.WriteAsync(21));

int received = await channel.Reader.ReadAsync();
await producer;
Console.WriteLine(received * 2);
