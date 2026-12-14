module main

import os

fn main() {
	if os.args.len < 5 {
		eprintln('Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]')
		exit(1)
	}

	input_path := os.args[1]
	output_path := os.args[2]
	out_w := os.args[3].int()
	out_h := os.args[4].int()
	mut workers := 1
	if os.args.len > 5 {
		w := os.args[5].int()
		workers = if w > 1 { w } else { 1 }
	}
	if out_w <= 0 || out_h <= 0 {
		eprintln('Invalid output dimensions')
		exit(1)
	}

	raw := os.read_bytes(input_path) or {
		eprintln('Failed to open ${input_path}')
		exit(1)
	}

	res := process_image(raw, out_w, out_h, workers) or {
		eprintln(err.msg())
		exit(1)
	}

	mut out_file := os.create(output_path) or {
		eprintln('Failed to open ${output_path} for writing')
		exit(1)
	}
	out_file.write_string(res.header) or {
		out_file.close()
		exit(1)
	}
	out_file.write(res.pixels) or {
		out_file.close()
		exit(1)
	}
	out_file.close()

	println('dimensions ${res.width}x${res.height} min ${res.min_byte} max ${res.max_byte} mean ${res.mean:.4f} sum ${res.sum}')
}
