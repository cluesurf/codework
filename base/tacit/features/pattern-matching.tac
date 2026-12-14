unit Grading {
  export public classify_score : Int -> Text =
    lambda score.
      match score {
        100 => "perfect",
        80..99 => "strong",
        60..79 => "passing",
        _ => "retry"
      };

  export public samples : (Text, Text, Text, Text) =
    (classify_score 100, classify_score 88, classify_score 65, classify_score 42);
}
