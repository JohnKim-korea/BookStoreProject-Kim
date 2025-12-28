<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<script type="text/javascript">

function logout(){
    $('#logout').attr('action', '/admin/logout');
    $('#logout').attr('method', 'post');
    $('input[name="${_csrf.parameterName}"]').val('${_csrf.token}');
    
    $('#logout').submit();
}



</script>

<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <a class="navbar-brand" href="<c:url value = '/admin/home'/>">관리 시스템</a>
    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <!--   <ul class="navbar-nav">
            <li class="nav-item active">
                <a class="nav-link" href="#">홈 <span class="sr-only">(current)</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">기능</a>
            </li>
        </ul> -->
    
       <c:if test="${not fn:contains(currentURI,'/login')}">
	    <ul class="navbar-nav ml-auto">
	        <li class="nav-item">
	    		${adminUserVO['name']}님
	    	</li>
	        
	        <li class="nav-item  ml-3">
	            <form id="logout" style="display: inline;">
				    <input type="hidden" name="${_csrf.parameterName}">
				</form>
				 <a href="javascript:logout();">로그아웃</a>
	        </li>
	    </ul>
	 </c:if>

    </div>
</nav>
