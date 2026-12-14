LET $words = ["ant", "bear", "cat"];
LET $total = 0;

FOR $word IN $words {
  LET $total = $total + string::len($word);
};

RETURN $total;
