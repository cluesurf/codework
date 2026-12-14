-- %default binds once and ignores conflicting re-declarations
%default answer 42
%default answer 99

seed = LOAD 'answers.csv' USING PigStorage(',') AS (candidate:int);
verified = FILTER seed BY candidate == $answer;

-- $answer remains bound to 42; 99 never overwrites it
DUMP verified;
