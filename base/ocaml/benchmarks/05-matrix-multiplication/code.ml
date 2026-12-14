let multiply_matrices n a b =
  let count = n * n in
  let c = Array.make count 0.0 in
  for i = 0 to n - 1 do
    let i_row = i * n in
    for k = 0 to n - 1 do
      let aik = a.(i_row + k) in
      let k_row = k * n in
      for j = 0 to n - 1 do
        c.(i_row + j) <- c.(i_row + j) +. aik *. b.(k_row + j)
      done
    done
  done;
  c

let matrix_stats n c =
  let count = n * n in
  let trace = ref 0.0 in
  for i = 0 to n - 1 do
    trace := !trace +. c.(i * n + i)
  done;
  let sum = ref 0.0 in
  for i = 0 to count - 1 do
    sum := !sum +. c.(i)
  done;
  let mid = n / 2 in
  (!trace, !sum, c.(0), c.(mid * n + mid), c.(count - 1))
