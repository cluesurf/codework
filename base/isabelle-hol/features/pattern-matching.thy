theory PatternMatching
  imports Main
begin

datatype score_band = Perfect | Strong | Passing | Retry

definition band_of :: "nat \<Rightarrow> score_band" where
  "band_of s =
    (if s = 100 then Perfect
     else if s \<ge> 80 \<and> s \<le> 99 then Strong
     else if s \<ge> 60 \<and> s \<le> 79 then Passing
     else Retry)"

definition classify_score :: "nat \<Rightarrow> string" where
  "classify_score s =
    (case band_of s of
      Perfect \<Rightarrow> ''perfect''
    | Strong \<Rightarrow> ''strong''
    | Passing \<Rightarrow> ''passing''
    | Retry \<Rightarrow> ''retry'')"

lemma classify_score_examples:
  "classify_score 100 = ''perfect'' \<and>
   classify_score 88 = ''strong'' \<and>
   classify_score 65 = ''passing'' \<and>
   classify_score 42 = ''retry''"
  by (simp add: classify_score_def band_of_def)

value "classify_score 88"

end
