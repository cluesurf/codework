module portable_simd_vector_types;

import std::io;

fn void main()
{
	float[<4>] left = { 1.0f, 2.0f, 3.0f, 4.0f };
	float[<4>] right = { 5.0f, 6.0f, 7.0f, 8.0f };
	float[<4>] sum = left + right;
	io::printfn("[%.0f, %.0f, %.0f, %.0f]", sum[0], sum[1], sum[2], sum[3]);
}
