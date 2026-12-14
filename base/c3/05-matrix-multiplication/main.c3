module main;

import std::io;
import std::io::file;
import std::core::mem;
import libc;

fn bool is_ws(char b)
{
	return b == ' ' || b == '\t' || b == '\n' || b == '\r' || b == '\v' || b == '\f';
}

fn char[]? read_all_bytes(String path)
{
	File fh = file::open(path, "rb")!;
	defer (void)fh.close();

	usz cap = 65536;
	usz len = 0;
	char* buf = mem::alloc_array(char, cap).ptr;
	while (true)
	{
		if (len == cap)
		{
			usz next_cap = cap * 2;
			char* next = mem::alloc_array(char, next_cap).ptr;
			for (usz i = 0; i < len; i++) next[i] = buf[i];
			mem::free(buf);
			buf = next;
			cap = next_cap;
		}
		usz? n_res = fh.read(buf[len..cap - 1]);
		if (catch err = n_res)
		{
			if (err == io::EOF) break;
			mem::free(buf);
			return err?;
		}
		if (n_res == 0) break;
		len += n_res;
	}
	return buf[:len];
}

fn String next_token(char[] data, usz* pos)
{
	usz n = data.len;
	while (*pos < n && is_ws(data[*pos])) (*pos)++;
	if (*pos >= n) return "";
	usz start = *pos;
	while (*pos < n && !is_ws(data[*pos])) (*pos)++;
	return (String)data[start..(*pos) - 1];
}

fn usz parse_usz(String tok)
{
	usz val = 0;
	for (usz i = 0; i < tok.len; i++)
	{
		if (tok[i] < '0' || tok[i] > '9') return 0;
		val = val * 10 + (usz)(tok[i] - '0');
	}
	return val;
}

fn double parse_double(String tok)
{
	char[128] buf;
	usz n = tok.len < 127 ? tok.len : 127;
	for (usz i = 0; i < n; i++) buf[i] = tok[i];
	buf[n] = '\0';
	return libc::strtod(&buf[0], null);
}

fn void matmul(usz n, double* a, double* b, double* c)
{
	for (usz i = 0; i < n; i++)
	{
		double* c_row = c + i * n;
		double* a_row = a + i * n;
		for (usz k = 0; k < n; k++)
		{
			double aik = a_row[k];
			double* b_row = b + k * n;
			for (usz j = 0; j < n; j++)
			{
				c_row[j] += aik * b_row[j];
			}
		}
	}
}

fn double clean_zero(double v)
{
	return v == 0.0 ? 0.0 : v;
}

fn int main(String[] args)
{
	if (args.len < 2)
	{
		io::eprintn("Usage: program <input_file>");
		return 1;
	}

	char[]? data_res = read_all_bytes(args[1]);
	if (catch err = data_res)
	{
		io::eprintfn("Failed to open %s", args[1]);
		return 1;
	}
	char[] data = data_res;
	defer mem::free(data.ptr);

	usz pos = 0;
	String n_tok = next_token(data, &pos);
	usz n = parse_usz(n_tok);
	if (n == 0)
	{
		io::eprintn("Invalid matrix size");
		return 1;
	}

	usz count = n * n;
	double* a = mem::alloc_array(double, count).ptr;
	double* b = mem::alloc_array(double, count).ptr;
	double* c = mem::new_array(double, count).ptr;
	defer mem::free(a);
	defer mem::free(b);
	defer mem::free(c);

	for (usz i = 0; i < count; i++)
	{
		String tok = next_token(data, &pos);
		if (tok.len == 0) return 1;
		a[i] = parse_double(tok);
	}
	for (usz i = 0; i < count; i++)
	{
		String tok = next_token(data, &pos);
		if (tok.len == 0) return 1;
		b[i] = parse_double(tok);
	}

	matmul(n, a, b, c);

	double trace = 0.0;
	for (usz i = 0; i < n; i++)
	{
		trace += c[i * n + i];
	}
	double sum = 0.0;
	for (usz i = 0; i < count; i++)
	{
		sum += c[i];
	}

	usz mid = n / 2;
	io::printfn("size %d", n);
	io::printfn("trace %.6f", clean_zero(trace));
	io::printfn("sum %.6f", clean_zero(sum));
	io::printfn(
		"corners %.6f %.6f %.6f",
		clean_zero(c[0]),
		clean_zero(c[mid * n + mid]),
		clean_zero(c[count - 1])
	);
	return 0;
}
