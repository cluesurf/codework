theory BlockScope
  imports Main
begin

lemma block_scope_demo:
  shows "\<exists>innerTotal outerTotal :: int. innerTotal = 25 \<and> outerTotal = 10"
proof -
  define total :: int where "total = 10"
  {
    define total :: int where "total = 25"
    have "total = 25" by (simp add: total_def)
  }
  have "total = 10" by (simp add: total_def)
  thus ?thesis by auto
qed

end
