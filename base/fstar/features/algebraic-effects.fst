module AlgebraicEffects

noeq type ask_eff (a : Type0) =
  | PureVal : a -> ask_eff a
  | PerformAsk : (string -> ask_eff a) -> ask_eff a

let ask : ask_eff string =
  PerformAsk (fun name -> PureVal name)

let rec bind (#a #b : Type0) (m : ask_eff a) (k : a -> ask_eff b)
  : Tot (ask_eff b) (decreases m) =
  match m with
  | PureVal x -> k x
  | PerformAsk resume -> PerformAsk (fun name -> bind (resume name) k)

let greet : ask_eff string =
  bind ask (fun name -> PureVal ("Hello, " ^ name ^ "!"))

let rec handle_ask (#a : Type0) (answer : string) (m : ask_eff a)
  : Tot a (decreases m) =
  match m with
  | PureVal x -> x
  | PerformAsk resume -> handle_ask answer (resume answer)

let verify_effect () : Lemma (handle_ask "Ada" greet == "Hello, Ada!") = ()
