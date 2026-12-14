module SumGrammar

import ParseTree;
import String;

lexical Num = [0-9]+;
start syntax Sum = sum: Num lhs "+" Num rhs;

int evalSum((Sum)`<Num lhs>+<Num rhs>`) = toInt("<lhs>") + toInt("<rhs>");

int runGrammar() = evalSum(parse(#Sum, "12+30"));
