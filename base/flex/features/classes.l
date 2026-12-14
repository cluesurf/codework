%option c++ noyywrap
%{
#include <iostream>
#include <string>

class BankAccount {
public:
  std::string owner;
  int balance;
  BankAccount(std::string o, int b) : owner(o), balance(b) {}
  int deposit(int amount) { balance += amount; return balance; }
};
%}
%%
"bank" {
  BankAccount a("Ada", 100), b("Lin", 100);
  std::cout << a.deposit(50) << " " << b.balance << "\n";
}
.|\n  ;
%%
