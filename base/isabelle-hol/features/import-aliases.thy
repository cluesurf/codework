theory ImportAliases
  imports Main
begin

locale json_parser
begin
  definition parse :: "string \<Rightarrow> string" where
    "parse _ = ''json_ok''"
end

locale toml_parser
begin
  definition parse :: "string \<Rightarrow> string" where
    "parse _ = ''toml_ok''"
end

interpretation jp: json_parser .
interpretation tp: toml_parser .

abbreviation parse_json :: "string \<Rightarrow> string" where
  "parse_json \<equiv> jp.parse"

abbreviation parse_toml :: "string \<Rightarrow> string" where
  "parse_toml \<equiv> tp.parse"

lemma aliased_parsers:
  "parse_json ''{}'' = ''json_ok'' \<and> parse_toml ''a = 1'' = ''toml_ok''"
  by (simp add: jp.parse_def tp.parse_def)

end
