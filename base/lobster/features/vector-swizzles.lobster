// Vector component swizzling and lane updates on float4
import vec

def bgr(v: float4) -> float3:
    return float3 { v.z, v.y, v.x }

var color = float4 { 1.0, 0.5, 0.25, 1.0 }
let swapped = color.bgr
color = float4 { 0.0, 1.0, color.z, color.w }

assert swapped == float3 { 0.25, 0.5, 1.0 }
assert color == float4 { 0.0, 1.0, 0.25, 1.0 }
print([string(swapped), string(color)])
