module RecordUpdate

type profile = {
  name : string;
  role : string;
  active : bool;
}

let original : profile = { name = "Ada"; role = "member"; active = true }
let promoted : profile = { original with role = "admin" }

let verify_update () : Lemma
  (promoted.name == "Ada" /\
   promoted.role == "admin" /\
   promoted.active == true /\
   original.role == "member") = ()
