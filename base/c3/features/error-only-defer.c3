module error_only_defer;

import std::io;
import std::core::mem;

faultdef INIT_FAILED;

struct Resource
{
	int handle;
}

fn Resource*? create_resource(bool should_fail)
{
	Resource* resource = mem::new(Resource, { .handle = 7 });
	defer catch mem::free(resource);
	if (should_fail) return INIT_FAILED~;
	return resource;
}

fn void main()
{
	if (try ok = create_resource(false))
	{
		io::printfn("kept handle=%d", ok.handle);
		mem::free(ok);
	}
	if (catch err = create_resource(true))
	{
		io::printfn("rolled back on %s", err);
	}
}
