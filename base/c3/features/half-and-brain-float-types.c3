module half_and_brain_float_types;

import std::io;

fn void main()
{
	float16 a = 1.5;
	float16 b = 2.25;
	float16 sum = a + b;
	float16 quantized = (float16)1000.5;
	bfloat brain = (bfloat)3.5;
	io::printfn("f16_size=%d bf16_size=%d sum=%.2f q=%.1f bf=%.1f",
		float16::size,
		bfloat::size,
		(double)sum,
		(double)quantized,
		(double)brain);
}
