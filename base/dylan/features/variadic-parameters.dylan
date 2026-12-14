define function sum-all (#rest numbers) => (total :: <integer>)
  reduce(\+, 0, numbers)
end function;

sum-all(1, 2, 3, 4); // 10
