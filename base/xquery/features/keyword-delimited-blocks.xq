xquery version "3.1";

declare function local:classify-sign($number as xs:integer) as xs:string {
  switch (true())
    case $number > 0 return "positive"
    case $number < 0 return "negative"
    default return "zero"
};

(
  local:classify-sign(5),
  local:classify-sign(-2),
  local:classify-sign(0)
)
