theory FixedWidthIntegers
  imports Main "HOL-Library.Word"
begin

definition small :: "8 word" where
  "small = 127"

definition port :: "16 word" where
  "port = 65535"

definition counter :: "64 word" where
  "counter = 1000000000000"

lemma word_byte_sizes:
  "LENGTH(8) div 8 = 1 \<and>
   LENGTH(16) div 8 = 2 \<and>
   LENGTH(64) div 8 = 8"
  by simp

lemma word_values:
  "sint small = 127 \<and> uint port = 65535 \<and> sint counter = 1000000000000"
  by (simp add: small_def port_def counter_def)

end
