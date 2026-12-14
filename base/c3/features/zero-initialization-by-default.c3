module zero_initialization_by_default;

import std::io;

struct Metrics
{
	int count;
	double ratio;
	bool active;
	String label;
}

fn void main()
{
	Metrics metrics;
	io::printfn("count=%d ratio=%.1f active=%s label_len=%d",
		metrics.count,
		metrics.ratio,
		metrics.active ? "true" : "false",
		metrics.label.len);
}
