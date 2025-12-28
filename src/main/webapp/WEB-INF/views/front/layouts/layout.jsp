<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
	<c:set var="currentURI" value="${requestScope['javax.servlet.forward.request_uri']}" scope="request" /> <!-- 현재주소 -->
    <title><tiles:insertAttribute name="title"/></title>
    <tiles:insertAttribute name="head" />
</head>
<body>
    <header class = "header">
        <tiles:insertAttribute name="header" />
    </header>
    <div> 
        <main>
            <tiles:insertAttribute name="content" />
        </main>
    </div>
    <footer class="footer">
        <tiles:insertAttribute name="footer" />
    </footer>
</body>
</html>