<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  int base = 10;
  int addBase(int x) {
    return x + base;
  }
  int invokeFromCaller() {
    int base = 100;
    return addBase(5);
  }
%>
<%= invokeFromCaller() %>
