module propagation_operator;

import std::io;

faultdef INVALID_PORT;

fn ushort? parse_port(String raw)
{
	int? parsed = raw.to_int();
	if (catch parsed) return INVALID_PORT~;
	if (parsed < 1 || parsed > 65535) return INVALID_PORT~;
	return (ushort)parsed;
}

fn ushort? sum_ports(String first, String second)
{
	return parse_port(first)! + parse_port(second)!;
}

fn void main()
{
	if (try total = sum_ports("8000", "80")) io::printfn("ok=%d", total);
	if (catch err = sum_ports("bad", "80")) io::printfn("err=%s", err);
}
