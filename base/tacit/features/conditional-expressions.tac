unit Temperature {
  export public classify_temp : Int -> Text =
    lambda temp.
      let tier =
        if @ge temp 30 then "hot"
        else if @ge temp 15 then "mild"
        else "cold" in
      tier;

  export public current_tier : Text = classify_temp 22;
}
