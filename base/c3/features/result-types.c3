module result_types;

import std::io;

struct PortResult
{
	bool is_ok;
	ushort port;
	String message;
}

fn PortResult parse_port(String text)
{
	int? parsed = text.to_int();
	if (catch parsed) return { .is_ok = false, .message = "invalid port" };
	if (parsed < 1 || parsed > 65535) return { .is_ok = false, .message = "out of range" };
	return { .is_ok = true, .port = (ushort)parsed };
}

fn void main()
{
	PortResult first = parse_port("8080");
	PortResult second = parse_port("0");
	PortResult third = parse_port("abc");
	io::printfn("ok=%d err1=%s err2=%s", first.port, second.message, third.message);
}
