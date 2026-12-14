theory RecordUpdate
  imports Main
begin

record profile =
  prof_name :: string
  prof_role :: string
  prof_active :: bool

definition original :: profile where
  "original = \<lparr> prof_name = ''Ada'', prof_role = ''member'', prof_active = True \<rparr>"

definition promoted :: profile where
  "promoted = original \<lparr> prof_role := ''admin'' \<rparr>"

lemma record_update_preserves_original:
  "prof_name promoted = ''Ada'' \<and>
   prof_role promoted = ''admin'' \<and>
   prof_active promoted \<and>
   prof_role original = ''member''"
  by (simp add: original_def promoted_def)

end
