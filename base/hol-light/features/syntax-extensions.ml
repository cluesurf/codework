(* Register a custom HOL Light grammar production: repeat N times do BODY. *)
let repeat_times = new_recursive_definition num_RECURSION
  `(repeat_times 0 (step:'a->'a) x = x) /\
   (!n step x. repeat_times (SUC n) step x = repeat_times n step (step x))`;;

reserve_words ["repeat"; "times"; "do"];;

let parse_repeat_do tokens =
  match tokens with
  | Resword "repeat" :: rest ->
      let count_ptm, after_count = parse_preterm 0 rest in
      (match after_count with
       | Resword "times" :: Resword "do" :: after_do ->
           let body_ptm, remaining = parse_preterm 0 after_do in
           let head = Combp (Varp ("repeat_times", dpty), count_ptm) in
           (Combp (head, body_ptm), remaining)
       | _ -> raise Noparse)
  | _ -> raise Noparse;;

install_parser ("repeat_do", parse_repeat_do);;

let REPEAT_THREE = prove
  (`(repeat 3 times do (\total. total + 1)) 0 = 3`,
   REWRITE_TAC[num_CONV `3`; num_CONV `2`; num_CONV `1`; repeat_times] THEN
   ARITH_TAC);;

let REPEAT_ZERO = prove
  (`(repeat 0 times do (\total. total + 1)) 0 = 0`,
   REWRITE_TAC[repeat_times]);;
