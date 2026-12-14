module error_propagation;

import std::io;

faultdef INVALID_PORT, PRIVILEGED_PORT;

fn ushort? parse_port(String raw)
{
	int? parsed = raw.to_int();
	if (catch parsed) return INVALID_PORT~;
	if (parsed < 1 || parsed > 65535) return INVALID_PORT~;
	return (ushort)parsed;
}

fn ushort? check_privileged(ushort port)
{
	if (port < 1024) return PRIVILEGED_PORT~;
	return port;
}

fn ushort? open_port(String raw)
{
	ushort port = parse_port(raw)!;
	return check_privileged(port)!;
}

fn void main()
{
	io::printfn("%d", open_port("8080") ?? 0);
	if (catch err = open_port("80")) io::printfn("err=%s", err);
}
