module ExistentialPackaging

module L = FStar.List.Tot

noeq type renderable =
  | Pack : #a:Type0 -> payload:a -> render:(a -> string) -> renderable

type text_node = { text : string }
type number_node = { num : int }

let pack_text (node : text_node) : renderable =
  Pack node (fun n -> n.text)

let pack_number (node : number_node) : renderable =
  Pack node (fun n -> string_of_int n.num)

let render_all (items : list renderable) : list string =
  L.map (fun item -> match item with | Pack payload format -> format payload) items

let rendered : list string =
  render_all [pack_text { text = "hi" }; pack_number { num = 9 }]
