xquery version "3.1";

declare function local:classify-score($score as xs:integer) as xs:string {
  switch (true())
    case $score = 100 return "perfect"
    case $score >= 80 and $score <= 99 return "strong"
    case $score >= 60 and $score <= 79 return "passing"
    default return "retry"
};

(
  local:classify-score(100),
  local:classify-score(88),
  local:classify-score(65),
  local:classify-score(42)
)
