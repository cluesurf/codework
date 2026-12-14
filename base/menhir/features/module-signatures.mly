%{
module type CounterSig = sig
  type t
  val zero : t
  val inc : t -> t
  val value : t -> int
end
module Counter : CounterSig = struct
  type t = int
  let zero = 0
  let inc n = n + 1
  let reset _ = 0
  let value n = n
end
%}
%token INC EOF
%start <int> count
%%
count:
  | steps = list(INC); EOF {
      Counter.value (List.fold_left (fun c _ -> Counter.inc c) Counter.zero steps)
    }
