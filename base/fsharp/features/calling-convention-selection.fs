open System.Runtime.InteropServices

[<UnmanagedFunctionPointer(CallingConvention.Cdecl)>]
type AddIntegersCallback = delegate of left: int * right: int -> int

let addIntegers (left: int) (right: int) =
    left + right

let callback = AddIntegersCallback(addIntegers)
let fnPtr = Marshal.GetFunctionPointerForDelegate(callback)
let roundTripped = Marshal.GetDelegateForFunctionPointer<AddIntegersCallback>(fnPtr)

printfn "%d" (roundTripped.Invoke(19, 23))
