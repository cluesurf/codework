<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%
  String greeting = "Hello, \"world\"\n";
  boolean hasQuote = greeting.contains("\"");
  boolean endsWithLf = greeting.endsWith("\n");
%>
<%= greeting %>quote=<%= hasQuote %> lf=<%= endsWithLf %>
