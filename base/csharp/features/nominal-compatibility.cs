using System;

static string CloseAccount(Account account) => $"closed-{account.Id}";

var account = new Account(1);
var customer = new Customer(1);
Console.WriteLine(CloseAccount(account));
// CloseAccount(customer); // Compile error CS1503: cannot convert 'Customer' to 'Account'
Console.WriteLine(customer.Id);

readonly record struct Account(int Id);
readonly record struct Customer(int Id);
