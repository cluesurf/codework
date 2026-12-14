module vector_swizzles;

import std::io;

fn void main()
{
	float[<4>] color = { 1.0f, 0.5f, 0.25f, 1.0f };
	float[<3>] swapped = color.bgr;
	color.xy = { 0.0f, 1.0f };
	io::printfn("swapped=(%.2f, %.2f, %.2f) color=(%.2f, %.2f, %.2f, %.2f)",
		swapped[0], swapped[1], swapped[2],
		color[0], color[1], color[2], color[3]);
}
