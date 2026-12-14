<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%
  boolean isReady = true;
  boolean hasError = false;
  boolean canProceed = isReady && !hasError;
  boolean blocked = !isReady || hasError;
%>
canProceed=<%= canProceed %> blocked=<%= blocked %>
