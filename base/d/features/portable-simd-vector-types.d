import core.simd : float4;
import std.stdio : writeln;

void main() {
    float4 left = [1.0f, 2.0f, 3.0f, 4.0f];
    float4 right = [5.0f, 6.0f, 7.0f, 8.0f];
    float4 sum = left + right;
    writeln(sum.array);
}
