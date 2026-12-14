newtype TId =
  TIntId(int n) { n = 42 } or
  TStrId(string s) { s = "ada" }

string formatId(TId id) {
  exists(int n | id = TIntId(n) and result = "#" + n.toString())
  or
  exists(string s | id = TStrId(s) and result = "@" + s)
}

from TId id
select formatId(id)
