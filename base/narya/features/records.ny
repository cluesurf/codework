def Book : Type := sig (
  title : String,
  pages : Nat
)

def sicp : Book := ( title := "SICP", pages := 657 )

def summarize (b : Book) : String :=
  concat (b .title) (concat " (" (concat (showNat (b .pages)) " pages)"))
