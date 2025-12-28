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
    <div>
        <main class="main" style="margin-top: -12%">
            <tiles:insertAttribute name="content" />
        </main>
    </div>
</body>

<script type="text/javascript">

$('.btn-link').click(function() {
    var icon = $(this).find('i');
    
    if (icon.hasClass('fa-chevron-up')) {
        icon.removeClass('fa-chevron-up').addClass('fa-chevron-down');
    } else {
        icon.removeClass('fa-chevron-down').addClass('fa-chevron-up');
    }
});

</script>
</html>

