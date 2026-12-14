Set word / ant, bear, cat /;
Parameter wordLen(word) / ant 3, bear 4, cat 3 /;
Scalar total / 0 /;

loop(word,
   total = total + wordLen(word);
);
Display total;
