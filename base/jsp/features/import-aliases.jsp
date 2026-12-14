<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%@ taglib prefix="json_parser" uri="http://example.com/tlds/json" %>
<%@ taglib prefix="toml_parser" uri="http://example.com/tlds/toml" %>
<%
  request.setAttribute("jsonText", "{\"port\":8080}");
  request.setAttribute("tomlText", "port = 8080");
%>
json=${json_parser:parse(jsonText)}
toml=${toml_parser:parse(tomlText)}
