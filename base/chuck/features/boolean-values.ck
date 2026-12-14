true => int isReady;
false => int hasError;

<<< (isReady && !hasError) >>>; // 1 (true)
<<< (!isReady || hasError) >>>; // 0 (false)
