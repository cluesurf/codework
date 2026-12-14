<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="name" value="Ada" />
<c:set var="unreadCount" value="3" />
<c:set var="status" value="Hello, ${name} (${unreadCount} unread)" />
${status}
