<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  static class MathModule {
    static int square(int x) {
      return x * x;
    }
    static class Test {
      static boolean runCheck() {
        return square(4) == 16;
      }
    }
  }
%>
square=<%= MathModule.square(5) %> test=<%= MathModule.Test.runCheck() %>
