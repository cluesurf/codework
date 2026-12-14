/* Variables inside a REXX procedure stay in scope after nested DO blocks */
say pick_label(1)
say pick_label(0)
exit 0

pick_label: procedure
  parse arg flag
  if flag then do
    label = "ready"
  end
  return label
