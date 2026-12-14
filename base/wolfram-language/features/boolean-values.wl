(* True and False are distinct boolean symbols separate from integers *)
isReady = True;
hasError = False;

Print[isReady && !hasError];         (* True *)
Print[!isReady || hasError];         (* False *)
Print[False || (3 > 5)];             (* False *)
Print[{BooleanQ[True], BooleanQ[1]}]; (* {True, False} *)
