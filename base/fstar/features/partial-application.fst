module PartialApplication

let format_tag (prefix : string) (text : string) : string =
  prefix ^ text

let info_log : string -> string = format_tag "[info] "

let verify_partial () : Lemma (info_log "ready" == "[info] ready") = ()
