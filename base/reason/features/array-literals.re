let inspectPrimes = () => {
  let primes = [|2, 3, 5, 7, 11|];
  let count = Array.length(primes);
  (count, primes[0], primes[count - 1]);
};

let () = {
  let (count, first, last) = inspectPrimes();
  assert(count == 5 && first == 2 && last == 11);
  Printf.printf("(%d, %d, %d)\n", count, first, last);
};
