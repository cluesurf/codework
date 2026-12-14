// Scilab uses leading % for special constants/bindings and $ for end-of-array indices
%count = 2;
scores = [10, 20];
%meta = struct("active", 1);
lastScore = scores($);
total = %count + length(scores);
disp([total, lastScore]); // 4  20
