<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  int probeCount = 0;
  boolean safeDivides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
  }
  boolean probeSideEffect() {
    probeCount++;
    return true;
  }
%>
<%
  probeCount = 0;
  boolean zeroSafe = safeDivides(0, 10);
  boolean skipped = true || probeSideEffect();
%>
zeroSafe=<%= zeroSafe %> skipped=<%= skipped %> probeCount=<%= probeCount %>
