<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="untrusted" value="<script>alert(1)</script>" />
<c:set var="rawHref" value="javascript:alert(1)" />
<c:set var="safeHref" value="${fn:startsWith(rawHref, 'https://') ? rawHref : '#blocked'}" />
<p><c:out value="${untrusted}" /></p>
<a href="<c:out value='${safeHref}' />">Profile</a>
