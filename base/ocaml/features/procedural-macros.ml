(* ppxlib deriver that generates [get_<field>] accessors for each record field. *)
open Ppxlib

let generate_getters ~loc ~path:_ (_rec_flag, type_declarations) =
  let module Builder = Ast_builder.Make (struct let loc = loc end) in
  List.concat_map
    (fun declaration ->
      match declaration.ptype_kind with
      | Ptype_record fields ->
          List.map
            (fun field ->
              let field_name = field.pld_name.txt in
              let getter = Builder.pvar ("get_" ^ field_name) in
              let access = Builder.pexp_field (Builder.evar "record") (Builder.Located.lident field_name) in
              [%stri let [%p getter] = fun record -> [%e access]])
            fields
      | _ -> [])
    type_declarations

let () =
  let str_type_decl = Deriving.Generator.make_noarg generate_getters in
  ignore (Deriving.add "getters" ~str_type_decl)
