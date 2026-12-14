module extension_functions;

import std::io;
import std::core::string;

fn String[] String.words(self)
{
	return self.tsplit(" ");
}

fn void main()
{
	@pool()
	{
		String[] parts = "alpha beta gamma".words();
		io::printfn("%d: %s, %s, %s", parts.len, parts[0], parts[1], parts[2]);
	};
}
