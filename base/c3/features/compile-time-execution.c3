module compile_time_execution;

import std::io;

macro long @factorial($n)
{
	var $acc = 1L;
	$for var $i = 2; $i <= $n; $i++:
		$acc *= $i;
	$endfor
	return $acc;
}

const long FACT_6 = @factorial(6);

fn void main()
{
	io::printfn("FACT_6=%d", FACT_6);
}
