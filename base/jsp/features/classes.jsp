<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  static class BankAccount {
    final String owner;
    int balance;
    BankAccount(String owner, int balance) {
      this.owner = owner;
      this.balance = balance;
    }
    int deposit(int amount) {
      this.balance += amount;
      return this.balance;
    }
  }
%>
<%
  BankAccount ada = new BankAccount("Ada", 100);
  BankAccount lin = new BankAccount("Lin", 100);
  int adaUpdated = ada.deposit(50);
%>
<%= ada.owner %>=<%= adaUpdated %> <%= lin.owner %>=<%= lin.balance %>
