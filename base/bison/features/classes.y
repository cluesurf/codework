%language "c++"
%code requires {
#include <string>
class BankAccount {
public:
    std::string owner;
    double balance;
    BankAccount(std::string o, double b) : owner(o), balance(b) {}
    double deposit(double amount) { balance += amount; return balance; }
};
}
%token RUN
%%
start : RUN {
    BankAccount ada("Ada", 100.0);
    BankAccount alan("Alan", 100.0);
    ada.deposit(50.0); /* ada.balance == 150.0, alan.balance == 100.0 */
} ;
%%
