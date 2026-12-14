theory ResultTypes
  imports Main
begin

datatype ('a, 'e) result = Ok 'a | Err 'e

definition parse_digit :: "char \<Rightarrow> nat option" where
  "parse_digit c =
    (let code = (of_char c :: nat)
     in if code \<ge> of_char (CHR ''0'') \<and> code \<le> of_char (CHR ''9'')
        then Some (code - of_char (CHR ''0''))
        else None)"

fun parse_nat_acc :: "nat \<Rightarrow> string \<Rightarrow> nat option" where
  "parse_nat_acc acc [] = Some acc"
| "parse_nat_acc acc (c # cs) =
    (case parse_digit c of
      None \<Rightarrow> None
    | Some d \<Rightarrow> parse_nat_acc (acc * 10 + d) cs)"

definition parse_port :: "string \<Rightarrow> (nat, string) result" where
  "parse_port s =
    (if s = [] then Err ''invalid port''
     else case parse_nat_acc 0 s of
       None \<Rightarrow> Err ''invalid port''
     | Some p \<Rightarrow>
         if p \<ge> 1 \<and> p \<le> 65535 then Ok p else Err ''out of range'')"

lemma parse_port_examples:
  "parse_port ''8080'' = Ok 8080 \<and>
   parse_port ''0'' = Err ''out of range'' \<and>
   parse_port ''abc'' = Err ''invalid port''"
  by eval

end
