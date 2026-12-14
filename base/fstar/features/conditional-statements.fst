module ConditionalStatements

open FStar.ST
open FStar.List.Tot

let record_sign (n : int) (log : ref (list string)) : St unit =
  if n > 0 then
    log := !log @ ["pos"]
  else if n = 0 then
    log := !log @ ["zero"]
  else
    log := !log @ ["neg"]

let sample_log () : St (list string) =
  let log = alloc [] in
  record_sign 4 log;
  record_sign 0 log;
  record_sign (-9) log;
  !log
