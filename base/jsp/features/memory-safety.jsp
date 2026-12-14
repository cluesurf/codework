<%@ page contentType="text/plain;charset=UTF-8" language="java" import="java.util.ArrayList,java.util.Collections,java.util.List" %>
<%
  List<Integer> owned = new ArrayList<>(List.of(4, 6, 10));
  List<Integer> readonlyView = Collections.unmodifiableList(owned);
  int sum = 0;
  for (int item : readonlyView) {
    sum += item;
  }
  owned.add(5);
%>
sum=<%= sum %> size=<%= owned.size() %>
