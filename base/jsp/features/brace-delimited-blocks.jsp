<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  int clamp(int value, int low, int high) {
    if (value < low) {
      return low;
    }
    if (value > high) {
      return high;
    }
    return value;
  }
%>
<%= clamp(12, 0, 10) %>
