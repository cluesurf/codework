#version 3.7;
#declare IsReady = true;
#declare HasError = false;
#declare ReadyAndClean = (IsReady & !HasError);
#declare NotReadyOrErr = (!IsReady | HasError);
#debug concat(str(ReadyAndClean, 0, 0), " ", str(NotReadyOrErr, 0, 0), "\n")
