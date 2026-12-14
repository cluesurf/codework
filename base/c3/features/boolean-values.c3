module boolean_values;

import std::io;

fn void main()
{
	bool is_ready = true;
	bool has_error = false;
	bool can_proceed = is_ready && !has_error;
	bool failed = !is_ready || has_error;
	bool compare = false || (3 > 5);
	bool is_bool_type = $Typeof(true)::typeid == bool::typeid;
	io::printfn("%s %s %s %s",
		can_proceed ? "true" : "false",
		failed ? "true" : "false",
		compare ? "true" : "false",
		is_bool_type ? "true" : "false");
}
