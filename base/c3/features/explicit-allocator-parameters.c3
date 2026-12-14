module explicit_allocator_parameters;

import std::io;
import std::core::mem;
import std::core::mem::allocator;

fn String? join_with_dash(Allocator alloc, String left, String right)
{
	usz total = left.len + 1 + right.len;
	char[] buffer = allocator::alloc_array_try(alloc, char, total)!;
	for (usz i = 0; i < left.len; i++) buffer[i] = left[i];
	buffer[left.len] = '-';
	for (usz i = 0; i < right.len; i++) buffer[left.len + 1 + i] = right[i];
	return (String)buffer;
}

fn void main()
{
	char[64] large_buf;
	OnStackAllocator large_alloc;
	large_alloc.init(&large_buf);
	if (try joined = join_with_dash(&large_alloc, "foo", "bar")) io::printn(joined);

	char[2] tiny_buf;
	OnStackAllocator tiny_alloc;
	tiny_alloc.init(&tiny_buf);
	if (catch err = join_with_dash(&tiny_alloc, "foo", "bar")) io::printfn("err=%s", err);
}
