-- Interactive Grunt shell session (run with: pig -x local)
-- grunt> %declare x 21
%declare x 21
-- grunt> seed = LOAD 'one.txt' AS (id:int);
seed = LOAD 'one.txt' AS (id:int);
-- grunt> doubled = FOREACH seed GENERATE $x * 2 AS answer;
doubled = FOREACH seed GENERATE $x * 2 AS answer;
-- grunt> DUMP doubled;
DUMP doubled;
