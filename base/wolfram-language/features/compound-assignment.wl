(* AddTo (+=) evaluates the part index expression once before updating in place *)
callCounter = 0;
getIndex[] := (callCounter += 1; 2);

SetAttributes[bumpSlot, HoldFirst];
bumpSlot[counts_Symbol, indexFunction_] := (
  counts[[indexFunction[]]] += 5;
  counts
);

(* Wolfram lists are 1-based, so index 2 selects the second element *)
scores = {10, 20};
bumpSlot[scores, getIndex];
Print[{scores, callCounter}]; (* {{10, 25}, 1} *)
