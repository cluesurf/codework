module CompileTimeReflection

open FStar.Tactics
module R = FStar.Reflection

type user = { id : int; name : string }

let rec quote_strings (xs : list string) : Tac R.term =
  match xs with
  | [] -> `([] #string)
  | h :: t ->
      let h_tm = R.pack_ln (R.Tv_Const (R.C_String h)) in
      let t_tm = quote_strings t in
      `((`#h_tm) :: (`#t_tm))

let field_names (ty_name : R.name) : Tac unit =
  match R.lookup_typ (cur_env ()) ty_name with
  | Some se ->
      (match R.inspect_sigelt se with
       | R.Sg_Inductive _ _ _ _ [(_, ctor_ty)] ->
           let binders, _ = collect_arr_bs ctor_ty in
           exact (quote_strings (map R.name_of_binder binders))
       | _ -> fail "expected record type")
  | None -> fail "type not found"

let user_fields : list string =
  synth_by_tactic (fun () -> field_names (`%user))
