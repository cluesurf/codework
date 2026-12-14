<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  int lineTotal(int unitPrice, int quantity) {
    return unitPrice * quantity;
  }
%>
<%
  int total = lineTotal(15, 3);
%>
<%= total %>
