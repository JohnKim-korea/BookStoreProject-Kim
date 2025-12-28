<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html>
<head>
	<c:set var="currentURI" value="${requestScope['javax.servlet.forward.request_uri']}" scope="request" /> <!-- 현재주소 -->
    <title><tiles:insertAttribute name="title"/></title>
    <tiles:insertAttribute name="head" />
</head>
<body>
    <header>
        <tiles:insertAttribute name="header" />
    </header>
    <div> <!-- class="container" -->
    <c:if test="${not fn:contains(currentURI,'/login')}">
        <aside class="sidebar">
            <tiles:insertAttribute name="sidebar" />
        </aside>
    </c:if>     
        <main class="main" style = "
        	<c:choose><c:when test="${not fn:contains(currentURI, '/login')}">margin-left: 260px;</c:when><c:otherwise></c:otherwise></c:choose>">
            <tiles:insertAttribute name="content" />
        </main>
    </div>
    <footer>
        <tiles:insertAttribute name="footer" />
    </footer>
</body>
</html>
