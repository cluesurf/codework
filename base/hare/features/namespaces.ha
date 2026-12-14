// Hare namespaces map directly to module directories (csv/ and tsv/),
// qualified at call sites with ::.
use csv;
use fmt;
use tsv;

export fn main() void = {
	const fields: [2]str = ["a", "b"];
	const csv_line = csv::format(fields[..]);
	defer free(csv_line);
	const tsv_line = tsv::format(fields[..]);
	defer free(tsv_line);
	assert(csv_line == "a,b" && tsv_line == "a\tb");
	fmt::printfln("{} | {}", csv_line, tsv_line)!;
};
