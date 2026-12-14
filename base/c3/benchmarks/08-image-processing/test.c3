module main;

import std::io;
import std::io::file;
import std::core::mem;
import std::core::string;
import code;

fn char[]? read_all_bytes(String path)
{
	File fh = file::open(path, "rb")!;
	defer (void)fh.close();

	long file_size = fh.size()!;
	if (file_size <= 0)
	{
		char[] empty = {};
		return empty;
	}
	usz len = (usz)file_size;
	char* buf = mem::alloc_array(char, (sz)len).ptr;
	usz total = 0;
	while (total < len)
	{
		sz n = fh.read(buf[total..len - 1])!;
		if (n <= 0) break;
		total += (usz)n;
	}
	return buf[:total];
}

fn int main(String[] args)
{
	if (args.len < 5)
	{
		io::eprintn("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
		return 1;
	}

	String input_path = args[1];
	String output_path = args[2];
	usz out_w = code::parse_usz(args[3]);
	usz out_h = code::parse_usz(args[4]);
	usz workers = 1;
	if (args.len > 5)
	{
		usz w = code::parse_usz(args[5]);
		workers = w > 1 ? w : 1;
	}
	if (out_w == 0 || out_h == 0)
	{
		io::eprintn("Invalid output dimensions");
		return 1;
	}

	char[]? raw_res = read_all_bytes(input_path);
	if (catch err = raw_res)
	{
		io::eprintfn("Failed to open %s", input_path);
		return 1;
	}
	char[] raw = raw_res;

	usz in_w = 0;
	usz in_h = 0;
	usz offset = 0;
	if (!code::parse_p6_header(raw, &in_w, &in_h, &offset))
	{
		mem::free(raw.ptr);
		io::eprintn("Invalid P6 PPM header");
		return 1;
	}
	usz in_count = in_w * in_h;
	if (raw.len < offset + in_count * 3)
	{
		mem::free(raw.ptr);
		io::eprintn("Truncated P6 pixel payload");
		return 1;
	}

	double* gray = mem::alloc_array(double, (sz)in_count).ptr;
	for (usz i = 0; i < in_count; i++)
	{
		usz p = offset + i * 3;
		gray[i] = 0.299 * (double)raw[p] + 0.587 * (double)raw[p + 1] + 0.114 * (double)raw[p + 2];
	}
	mem::free(raw.ptr);
	defer mem::free(gray);

	usz out_count = out_w * out_h;
	char* pixels = mem::alloc_array(char, (sz)out_count).ptr;
	defer mem::free(pixels);

	ImageStats stats = code::process_image(gray, in_w, in_h, out_w, out_h, workers, pixels);

	File? out_res = file::open(output_path, "wb");
	if (catch err = out_res)
	{
		io::eprintfn("Failed to open %s for writing", output_path);
		return 1;
	}
	File out_fp = out_res;
	defer (void)out_fp.close();

	String pgm_header = string::format(mem, "P5\n%d %d\n255\n", out_w, out_h);
	defer mem::free(pgm_header.ptr);
	out_fp.write((char[])pgm_header)!!;
	out_fp.write(pixels[:out_count])!!;

	io::printfn(
		"dimensions %dx%d min %d max %d mean %.4f sum %d",
		out_w,
		out_h,
		(uint)stats.min_byte,
		(uint)stats.max_byte,
		stats.mean,
		stats.sum
	);
	return 0;
}
