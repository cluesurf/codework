<%@ page contentType="text/plain;charset=UTF-8" language="java" import="java.util.List" %>
<%!
  <T> T firstOrDefault(List<T> items, T fallback) {
    return items.isEmpty() ? fallback : items.get(0);
  }
%>
<%
  Integer number = firstOrDefault(List.of(10, 20), 0);
  String label = firstOrDefault(List.<String>of(), "none");
%>
<%= number %>, <%= label %>
