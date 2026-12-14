theory RadixLiterals
  imports Main
begin

(* HOL numerals are encoded in binary via num.One, num.Bit0, and num.Bit1,
   and HOL.String supports hexadecimal CHR literals such as CHR 0x2A. *)
definition bin_42 :: nat where
  "bin_42 = numeral (num.Bit0 (num.Bit1 (num.Bit0 (num.Bit1 (num.Bit0 num.One)))))"

definition hex_char_42 :: nat where
  "hex_char_42 = of_char (CHR 0x2A)"

definition digit_val :: "char \<Rightarrow> nat" where
  "digit_val c =
    (let code = (of_char c :: nat)
     in if code \<ge> of_char (CHR ''0'') \<and> code \<le> of_char (CHR ''9'')
        then code - of_char (CHR ''0'')
        else code - of_char (CHR ''A'') + 10)"

definition parse_radix :: "nat \<Rightarrow> string \<Rightarrow> nat" where
  "parse_radix base digits = foldl (\<lambda>acc c. acc * base + digit_val c) 0 digits"

lemma radix_all_42:
  "bin_42 = 42 \<and>
   parse_radix 2 ''101010'' = 42 \<and>
   parse_radix 8 ''52'' = 42 \<and>
   parse_radix 16 ''2A'' = 42 \<and>
   hex_char_42 = 42"
  by eval

end
