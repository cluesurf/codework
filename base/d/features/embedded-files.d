// Compile with `-J.` pointing to the directory containing version.txt ("1.4.0"):
// dmd -J. embedded-files.d
import std.stdio : writeln;
import std.string : strip;

enum string embeddedVersion = import("version.txt");

void main() {
    string versionText = embeddedVersion.strip();
    writeln(versionText, " ", versionText.length);
}
