module error_unions;

import std::io;

faultdef INVALID_PORT, OUT_OF_RANGE;

fn ushort? parse_port(String text)
{
	int? parsed = text.to_int();
	if (catch parsed) return INVALID_PORT~;
	if (parsed < 1 || parsed > 65535) return OUT_OF_RANGE~;
	return (ushort)parsed;
}

fn void main()
{
	if (try port = parse_port("8080")) io::printfn("ok=%d", port);
	if (catch err = parse_port("0")) io::printfn("err=%s", err);
}
