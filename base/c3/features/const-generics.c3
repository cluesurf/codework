module fixed_vec <Type, SIZE>;

struct FixedVec
{
	Type[SIZE] items;
}

fn usz FixedVec.len(&self) => SIZE;

<*
 @require SIZE > 0
*>
fn Type FixedVec.head(&self) => self.items[0];

module const_generics_demo;

import std::io;
import fixed_vec;

fn void main()
{
	FixedVec{int, 3} vector = { .items = { 1, 2, 3 } };
	io::printfn("len=%d head=%d", vector.len(), vector.head());
}
