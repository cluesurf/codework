define function parallel-sum () => (total :: <integer>)
  let left-sum :: <integer> = 0;
  let right-sum :: <integer> = 0;
  let t1 = make(<thread>, function: method () left-sum := reduce(\+, 0, #[1, 2, 3]) end);
  let t2 = make(<thread>, function: method () right-sum := reduce(\+, 0, #[4, 5, 6]) end);
  join-thread(t1, t2);
  left-sum + right-sum
end function;

parallel-sum(); // 21
