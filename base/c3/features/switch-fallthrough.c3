module switch_fallthrough;

import std::io;
import std::collections::list;

fn void permissions(String role, List{String}* granted)
{
	switch (role)
	{
		case "admin":
			granted.push("delete");
			nextcase;
		case "editor":
			granted.push("write");
			nextcase;
		case "viewer":
			granted.push("read");
		default:
			break;
	}
}

fn void main()
{
	List{String} admin_perms;
	admin_perms.init(mem);
	defer admin_perms.free();
	permissions("admin", &admin_perms);
	io::printfn("%d: %s %s %s", admin_perms.len(), admin_perms[0], admin_perms[1], admin_perms[2]);
}
