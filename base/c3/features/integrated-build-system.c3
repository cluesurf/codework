// project.json manifest built natively via: c3c build greet-cli
// {
//   "langrev": "1",
//   "sources": ["src/**"],
//   "targets": {
//     "greet-cli": { "type": "executable" }
//   }
// }
module greet_cli;

import std::io;

fn int main()
{
	io::printn("Hello from greet-cli!");
	return 0;
}
