<%@ page contentType="text/plain;charset=UTF-8" language="java" import="java.util.List" %>
<%
  var numbers = List.of(1, 2, 3);
  var total = 0;
  for (var value : numbers) {
    total += value * 2;
  }
%>
<%= total %>
