using System;
using System.Runtime.Intrinsics;
using System.Runtime.Intrinsics.Arm;
using System.Runtime.Intrinsics.X86;

static Vector128<float> AddFourF32(Vector128<float> left, Vector128<float> right) =>
    Sse.IsSupported ? Sse.Add(left, right)
    : AdvSimd.IsSupported ? AdvSimd.Add(left, right)
    : left + right;

var result = AddFourF32(
    Vector128.Create(1f, 2f, 3f, 4f),
    Vector128.Create(10f, 20f, 30f, 40f));
Console.WriteLine(result);
