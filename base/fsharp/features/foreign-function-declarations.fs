open System.Runtime.InteropServices

module Native =
    [<DllImport("libc", EntryPoint = "abs")>]
    extern int cAbs(int value)

printfn "%d" (Native.cAbs(-42))
printfn "%d" (Native.cAbs(17))
