using System;

static string FormatStatus(string name, int unreadCount) =>
    $"Hello, {name} ({unreadCount} unread)";

Console.WriteLine(FormatStatus("Ada", 3));
