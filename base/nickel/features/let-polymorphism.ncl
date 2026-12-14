let pair_identity : { number : Number, text : String } =
  let id : forall a. a -> a = fun value => value in
  {
    number = id 42,
    text = id "ok",
  }
in
pair_identity
