<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  String displayName(String nickname) {
    return nickname == null ? "guest" : nickname;
  }
%>
<%
  String nickname = null;
%>
<%= displayName(nickname) %>, <%= displayName("") %>
