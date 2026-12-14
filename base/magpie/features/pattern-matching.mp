module grading.classify
exports { @classify_score }
imports { }
digest "0000000000000000"

fn @classify_score(score: i64) -> str {
bb0:
  %label: str = match %score {
    100 => const.str "perfect"
    80..=99 => const.str "strong"
    60..=79 => const.str "passing"
    _ => const.str "retry"
  }
  ret %label
}
