// Publish as a native shared library (.so/.dylib/.dll) with NativeAOT:
// dotnet publish -c Release -p:PublishAot=true -p:NativeLib=Shared
using System.Runtime.InteropServices;

public static class NativeExports
{
    [UnmanagedCallersOnly(EntryPoint = "multiplyValues")]
    public static int MultiplyValues(int first, int second) => first * second;
}
