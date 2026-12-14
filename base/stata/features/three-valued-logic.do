clear
input str3 name bonus
"Ada" 10
"Ben" .
end

// Guard missing (.) explicitly since Stata compares . as +infinity
gen eq_missing = missing(bonus)
gen unknown_and_false = cond(missing(bonus), 0, 0)
gen unknown_or_true = 1
keep if !missing(bonus) & bonus != 10
list name bonus, noobs
