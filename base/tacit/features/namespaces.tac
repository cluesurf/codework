unit Csv {
  export public format : Text -> Text =
    lambda x. @concat x ",";
}

unit Tsv {
  export public format : Text -> Text =
    lambda x. @concat x "\t";
}

unit Main {
  export public main : Unit -> (Text, Text) =
    lambda _. (Csv::format "ada", Tsv::format "ada");
}
