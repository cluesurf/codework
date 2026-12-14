let parse_int_default s default =
  try int_of_string s with Failure _ -> default

let () =
  let limit =
    if Array.length Sys.argv > 1 then
      max 0 (parse_int_default Sys.argv.(1) 1000000)
    else
      1000000
  in
  if limit < 2 then
    print_endline "0 0 0"
  else begin
    let is_prime = Bytes.make (limit + 1) '\001' in
    Bytes.set is_prime 0 '\000';
    Bytes.set is_prime 1 '\000';
    let p = ref 2 in
    while !p * !p <= limit do
      if Bytes.get is_prime !p = '\001' then begin
        let step = !p in
        let m = ref (step * step) in
        while !m <= limit do
          Bytes.set is_prime !m '\000';
          m := !m + step
        done
      end;
      incr p
    done;
    let count = ref 0 in
    let last_prime = ref 0 in
    let sum = ref 0L in
    for i = 2 to limit do
      if Bytes.get is_prime i = '\001' then begin
        incr count;
        last_prime := i;
        sum := Int64.add !sum (Int64.of_int i)
      end
    done;
    Printf.printf "%d %d %Ld\n" !count !last_prime !sum
  end
