module volatile_access;

import std::io;

fn void main()
{
	uint register_backing = 0;
	uint* status_register = &register_backing;
	@volatile_store(status_register, 0x1u);
	@volatile_store(status_register, 0x2u);
	uint first_read = @volatile_load(status_register);
	uint second_read = @volatile_load(status_register);
	io::printfn("0x%X 0x%X", first_read, second_read);
}
