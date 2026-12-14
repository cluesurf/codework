Var target

Function DispatchByMode
  Pop $0
  StrCmp $0 "1" 0 mode_two
  GetLabelAddress $target lbl_200
  Goto run_target
mode_two:
  GetLabelAddress $target lbl_300
run_target:
  Goto $target
lbl_200:
  Push "branch-200"
  Return
lbl_300:
  Push "branch-300"
FunctionEnd
