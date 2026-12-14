module embedded_files;

import std::io;
import std::core::string;

const char[*] VERSION_BYTES = $embed("version.txt");

fn String embedded_version_text()
{
	return ((String)&VERSION_BYTES).trim();
}

fn void main()
{
	String version = embedded_version_text();
	io::printfn("%s (len=%d)", version, version.len);
}
