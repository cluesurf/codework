avg←+/÷≢
avg 2 4 9
axes←["city":"NY" "LA";"month":"Jan" "Feb" "Mar"]
sales←axes:[10 20 30◇40 50 60]
"LA" "Feb"⌷sales
+/⍠"month" sales
