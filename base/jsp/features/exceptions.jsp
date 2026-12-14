<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  int parsePositive(String text) {
    int value = Integer.parseInt(text);
    if (value <= 0) {
      throw new IllegalArgumentException("Expected positive integer: " + text);
    }
    return value;
  }
  int safeParse(String text) {
    try {
      return parsePositive(text);
    } catch (IllegalArgumentException error) {
      return 0;
    }
  }
%>
<%= safeParse("-4") %>, <%= safeParse("12") %>
