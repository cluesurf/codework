(* Uses smlnj-lib HashTable, shipped with MLton and SML/NJ. *)
exception NotFound

fun lookupUpdatedScore key =
  let
    val scores : (string, int) HashTable.hash_table =
      HashTable.mkTable (HashString.hashString, op =) (8, NotFound)
  in
    HashTable.insert scores ("ada", 95);
    HashTable.insert scores ("lin", 88);
    HashTable.insert scores ("sam", 91);
    HashTable.insert scores ("lin", 92);
    HashTable.lookup scores key
  end

val () =
  print (
    Int.toString (lookupUpdatedScore "lin") ^ ", " ^
    Int.toString (lookupUpdatedScore "ada") ^ "\n"
  )
