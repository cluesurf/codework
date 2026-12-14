module main;

import std::io;
import std::io::file;
import std::core::mem;
import std::core::string;
import std::math;
import std::thread;

fn usz clamp_size(long v, long lo, long hi)
{
	if (v < lo) return (usz)lo;
	if (v > hi) return (usz)hi;
	return (usz)v;
}

fn bool is_pnm_space(char b)
{
	return b == ' ' || b == '\t' || b == '\n' || b == '\r';
}

fn char[]? read_all_bytes(String path)
{
	File fh = file::open(path, "rb")!;
	defer (void)fh.close();

	usz len = fh.seek(0, END)!;
	fh.seek(0, SET)!;
	if (len == 0)
	{
		char[] empty = {};
		return empty;
	}
	char* buf = mem::alloc_array(char, len).ptr;
	usz total = 0;
	while (total < len)
	{
		usz n = fh.read(buf[total..len - 1])!;
		if (n == 0) break;
		total += n;
	}
	return buf[:total];
}

fn usz parse_usz(String tok)
{
	if (tok.len == 0) return 0;
	usz val = 0;
	for (usz i = 0; i < tok.len; i++)
	{
		if (tok[i] < '0' || tok[i] > '9') return 0;
		val = val * 10 + (usz)(tok[i] - '0');
	}
	return val;
}

fn bool parse_p6_header(char[] buf, usz* out_w, usz* out_h, usz* out_offset)
{
	usz i = 0;
	String[4] tokens;
	usz tok_count = 0;

	while (tok_count < 4 && i < buf.len)
	{
		while (i < buf.len && is_pnm_space(buf[i])) i++;
		if (i < buf.len && buf[i] == '#')
		{
			while (i < buf.len && buf[i] != '\n') i++;
			continue;
		}
		usz start = i;
		while (i < buf.len && !is_pnm_space(buf[i]) && buf[i] != '#') i++;
		if (i > start)
		{
			tokens[tok_count++] = (String)buf[start..i - 1];
		}
	}

	if (tok_count < 4 || tokens[0].len != 2 || tokens[0][0] != 'P' || tokens[0][1] != '6') return false;
	usz w = parse_usz(tokens[1]);
	usz h = parse_usz(tokens[2]);
	usz maxval = parse_usz(tokens[3]);
	if (w == 0 || h == 0 || maxval != 255 || i + 1 > buf.len) return false;

	*out_w = w;
	*out_h = h;
	*out_offset = i + 1;
	return true;
}

struct StageTask
{
	double* src;
	double* dst;
	usz in_w;
	usz in_h;
	usz out_w;
	usz out_h;
	usz y_start;
	usz y_end;
	double local_min;
	double local_max;
}

fn int resize_worker(void* arg)
{
	StageTask* t = (StageTask*)arg;
	for (usz dy = t.y_start; dy < t.y_end; dy++)
	{
		double sy = t.out_h > 1 ? ((double)dy * (double)(t.in_h - 1)) / (double)(t.out_h - 1) : 0.0;
		usz y0 = (usz)math::floor(sy);
		usz y1 = y0 + 1 < t.in_h ? y0 + 1 : t.in_h - 1;
		double fy = sy - (double)y0;
		double* row_out = t.dst + dy * t.out_w;
		for (usz dx = 0; dx < t.out_w; dx++)
		{
			double sx = t.out_w > 1 ? ((double)dx * (double)(t.in_w - 1)) / (double)(t.out_w - 1) : 0.0;
			usz x0 = (usz)math::floor(sx);
			usz x1 = x0 + 1 < t.in_w ? x0 + 1 : t.in_w - 1;
			double fx = sx - (double)x0;
			double v00 = t.src[y0 * t.in_w + x0];
			double v10 = t.src[y0 * t.in_w + x1];
			double v01 = t.src[y1 * t.in_w + x0];
			double v11 = t.src[y1 * t.in_w + x1];
			row_out[dx] = (1.0 - fx) * (1.0 - fy) * v00
				+ fx * (1.0 - fy) * v10
				+ (1.0 - fx) * fy * v01
				+ fx * fy * v11;
		}
	}
	return 0;
}

fn int blur_worker(void* arg)
{
	double[5] weights = { 1.0, 4.0, 6.0, 4.0, 1.0 };
	StageTask* t = (StageTask*)arg;
	long max_x = (long)t.out_w - 1;
	long max_y = (long)t.out_h - 1;

	for (usz y = t.y_start; y < t.y_end; y++)
	{
		double* row_out = t.dst + y * t.out_w;
		for (usz x = 0; x < t.out_w; x++)
		{
			double acc = 0.0;
			for (long ky = -2; ky <= 2; ky++)
			{
				usz sy = clamp_size((long)y + ky, 0, max_y);
				double wy = weights[(usz)(ky + 2)];
				double* src_row = t.src + sy * t.out_w;
				for (long kx = -2; kx <= 2; kx++)
				{
					usz sx = clamp_size((long)x + kx, 0, max_x);
					acc += src_row[sx] * wy * weights[(usz)(kx + 2)];
				}
			}
			row_out[x] = acc / 256.0;
		}
	}
	return 0;
}

fn int sobel_worker(void* arg)
{
	StageTask* t = (StageTask*)arg;
	long max_x = (long)t.out_w - 1;
	long max_y = (long)t.out_h - 1;
	double local_min = double::inf;
	double local_max = -double::inf;

	for (usz y = t.y_start; y < t.y_end; y++)
	{
		usz ym1 = clamp_size((long)y - 1, 0, max_y) * t.out_w;
		usz y0 = y * t.out_w;
		usz yp1 = clamp_size((long)y + 1, 0, max_y) * t.out_w;
		double* row_out = t.dst + y0;
		for (usz x = 0; x < t.out_w; x++)
		{
			usz xm1 = clamp_size((long)x - 1, 0, max_x);
			usz xp1 = clamp_size((long)x + 1, 0, max_x);
			double gx = -t.src[ym1 + xm1] + t.src[ym1 + xp1]
				- 2.0 * t.src[y0 + xm1] + 2.0 * t.src[y0 + xp1]
				- t.src[yp1 + xm1] + t.src[yp1 + xp1];
			double gy = -t.src[ym1 + xm1] - 2.0 * t.src[ym1 + x] - t.src[ym1 + xp1]
				+ t.src[yp1 + xm1] + 2.0 * t.src[yp1 + x] + t.src[yp1 + xp1];
			double mag = math::hypot(gx, gy);
			row_out[x] = mag;
			if (mag < local_min) local_min = mag;
			if (mag > local_max) local_max = mag;
		}
	}
	t.local_min = local_min;
	t.local_max = local_max;
	return 0;
}

alias StageFn = fn int(void* arg);

fn void run_stage(StageFn func, StageTask* tasks, usz thread_count)
{
	if (thread_count <= 1)
	{
		func(&tasks[0]);
		return;
	}
	Thread[] threads = mem::alloc_array(Thread, thread_count);
	defer mem::free(threads.ptr);
	for (usz i = 0; i < thread_count; i++)
	{
		threads[i].create(func, &tasks[i])!!;
	}
	for (usz i = 0; i < thread_count; i++)
	{
		threads[i].join()!!;
	}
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
	usz out_w = parse_usz(args[3]);
	usz out_h = parse_usz(args[4]);
	usz workers = 1;
	if (args.len > 5)
	{
		usz w = parse_usz(args[5]);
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
	if (!parse_p6_header(raw, &in_w, &in_h, &offset))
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

	double* gray = mem::alloc_array(double, in_count).ptr;
	for (usz i = 0; i < in_count; i++)
	{
		usz p = offset + i * 3;
		gray[i] = 0.299 * (double)raw[p] + 0.587 * (double)raw[p + 1] + 0.114 * (double)raw[p + 2];
	}
	mem::free(raw.ptr);
	defer mem::free(gray);

	usz out_count = out_w * out_h;
	double* resized = mem::alloc_array(double, out_count).ptr;
	double* blurred = mem::alloc_array(double, out_count).ptr;
	double* edges = mem::alloc_array(double, out_count).ptr;
	char* pixels = mem::alloc_array(char, out_count).ptr;
	defer mem::free(resized);
	defer mem::free(blurred);
	defer mem::free(edges);
	defer mem::free(pixels);

	usz thread_count = workers < out_h ? workers : out_h;
	if (thread_count < 1) thread_count = 1;
	StageTask* tasks = mem::new_array(StageTask, thread_count).ptr;
	defer mem::free(tasks);

	usz rows_per_chunk = (out_h + thread_count - 1) / thread_count;
	usz active_tasks = 0;
	for (usz i = 0; i < thread_count; i++)
	{
		usz y_start = i * rows_per_chunk;
		if (y_start >= out_h) break;
		usz y_end = y_start + rows_per_chunk;
		if (y_end > out_h) y_end = out_h;
		tasks[active_tasks].in_w = in_w;
		tasks[active_tasks].in_h = in_h;
		tasks[active_tasks].out_w = out_w;
		tasks[active_tasks].out_h = out_h;
		tasks[active_tasks].y_start = y_start;
		tasks[active_tasks].y_end = y_end;
		active_tasks++;
	}

	for (usz i = 0; i < active_tasks; i++)
	{
		tasks[i].src = gray;
		tasks[i].dst = resized;
	}
	run_stage(&resize_worker, tasks, active_tasks);

	for (usz i = 0; i < active_tasks; i++)
	{
		tasks[i].src = resized;
		tasks[i].dst = blurred;
	}
	run_stage(&blur_worker, tasks, active_tasks);

	for (usz i = 0; i < active_tasks; i++)
	{
		tasks[i].src = blurred;
		tasks[i].dst = edges;
		tasks[i].local_min = double::inf;
		tasks[i].local_max = -double::inf;
	}
	run_stage(&sobel_worker, tasks, active_tasks);

	double min_v = double::inf;
	double max_v = -double::inf;
	for (usz i = 0; i < active_tasks; i++)
	{
		if (tasks[i].local_min < min_v) min_v = tasks[i].local_min;
		if (tasks[i].local_max > max_v) max_v = tasks[i].local_max;
	}

	double span = max_v - min_v;
	char min_byte = 255;
	char max_byte = 0;
	ulong sum = 0;

	for (usz i = 0; i < out_count; i++)
	{
		char val = 0;
		if (span >= 1e-12)
		{
			double scaled = math::floor(((edges[i] - min_v) * 255.0) / span + 0.5);
			if (scaled < 0.0)
			{
				val = 0;
			}
			else if (scaled > 255.0)
			{
				val = 255;
			}
			else
			{
				val = (char)scaled;
			}
		}
		pixels[i] = val;
		if (val < min_byte) min_byte = val;
		if (val > max_byte) max_byte = val;
		sum += (ulong)val;
	}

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

	double mean = (double)sum / (double)out_count;
	io::printfn(
		"dimensions %dx%d min %d max %d mean %.4f sum %d",
		out_w,
		out_h,
		(uint)min_byte,
		(uint)max_byte,
		mean,
		sum
	);
	return 0;
}
