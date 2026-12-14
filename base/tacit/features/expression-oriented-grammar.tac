unit Parity {
  export public parity_label : Int -> Text =
    lambda n.
      let label = if @eq (@mod n 2) 0 then "even" else "odd" in
      label;

  export public even_label : Text = parity_label 8;
  export public odd_label : Text = parity_label 7;
}
