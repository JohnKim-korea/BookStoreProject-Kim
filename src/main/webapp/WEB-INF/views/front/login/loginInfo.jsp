<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<script type="text/javascript">
function KaKaoLogin (login){
	location.href="<c:url value='/login/loginProcess?login='/>" + login;
}

function NaverLogin(login) {
    location.href="<c:url value='/login/loginProcess?login='/>" + login;
}


</script>

<div class="login-main-content">
	<div class="sub-title">
		<h2>로그인 페이지 </h2>
		<div class = "float-right custom-button">
			<a href="<c:url value = "/home"/>"><i class="fas fa-home"></i> 홈</a>
		</div>
		<p>(네이버,카카오) 둘중에 하나 로그인을 할수있습니다. 오류발생시 로그인 후 문의하기 페이지에서 문의하시기 바랍니다. </p>
	</div>
	<div class="login-content">
	
		<h2>SNS 로그인 </h2>	
	    <div class="kakao-login">
		    <button class="kakao-btn" onclick="KaKaoLogin('K');">
		        <img src="<c:url value='/resources/front/images/kakaoLogo.png' />" alt="카카오 로고" class="kakao-logo">
		        카카오 계정으로 로그인
		    </button>
		</div>
		
		<div class="naver-login">
		    <button class="naver-btn" onclick="NaverLogin('N');">
		        <img src="<c:url value='/resources/front/images/naverLogo.png' />" alt="네이버 로고" class="naver-logo">
		        네이버 계정으로 로그인
		    </button>
		</div>
		
	</div>
</div>
