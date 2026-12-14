<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  long sumStep(int limit) {
    long total = 0;
    for (int i = 1; i <= limit; i++) {
      total += i;
    }
    return total;
  }
%>
<%
  long result = 0;
  for (int run = 0; run < 200; run++) {
    result = sumStep(100000);
  }
%>
<%= result %>
