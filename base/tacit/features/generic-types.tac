unit Generics {
  export public first_or_default : forall a. List a -> a -> a =
    lambda items. lambda fallback.
      match items {
        [] => fallback,
        [head | _] => head
      };

  export public num_result : Int =
    first_or_default [10, 20] 0;

  export public text_result : Text =
    first_or_default [] "none";
}
