<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
    
    
<nav class="navbar navbar-expand-lg navbar-dark"> <!-- 주황색 배경 -->
    <a class="navbar-brand" href="<c:url value="/home"/>">
    	<img alt="도서로고" src="<c:url value='/resources/front/images/bookLogo.png'/>" width="50" height="30">
    	도서 판매 사이트
    </a>
    <button class="navbar-toggler" type="button" data-toggle="collapse"
        data-target="#navbarNav" aria-controls="navbarNav"
        aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ml-auto">
        	<c:if test="${empty member}">						
            	<li class="nav-item"><a class="nav-link" href="<c:url value="/login/loginInfo"/>">로그인</a></li>
            </c:if>
           <c:if test="${not empty member}">
			    <li class="nav-item dropdown">
			        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
			            ${member['NICKNAME']}님
			        </a>
			       <div class="dropdown-menu custom-dropdown" aria-labelledby="userDropdown">
					    <a class="dropdown-item" href="<c:url value='/login/myPage/myhome' />"><i class="fas fa-user"></i> 마이페이지</a>
					    <a class="dropdown-item" href="<c:url value='/freeBoard/myPage/freeBoardList' />"> <i class="fas fa-comments"></i> 나의 자유게시판</a>
					    <a class="dropdown-item" href="<c:url value="/book/myPage/shoppingCart"/>"> <i class="fas fa-shopping-cart"></i> 나의장바구니</a>
					    <a class="dropdown-item" href="<c:url value="/myPage/getPurChaseList"/>"><i class="fas fa-receipt"></i> 나의구매내역</a>
					    <a class="dropdown-item" href="<c:url value="/myPage/inquiryList"/>"><i class="fas fa-comment-dots"></i>1:1문의하기</a>
					    <a class="dropdown-item logout-item" href="javascript:void(0);" onclick="Logout('${member['로그인']}');"> <i class="fas fa-sign-out-alt"></i> 로그아웃</a>
					</div>
			    </li>
			</c:if>
                <!-- 전체목록 드롭다운 메뉴 -->
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                    전체목록
                </a>
                <div class="dropdown-menu custom-dropdown" aria-labelledby="navbarDropdown">
                    <a class="dropdown-item" href="<c:url value="/book/bookList"/>"><i class="fas fa-book"></i> 도서 목록</a>
                    <a class="dropdown-item" href="<c:url value="/freeBoard/freeBoardList"/>"><i class="fas fa-comments"></i> 자유게시판</a>
                    <a class="dropdown-item" href="<c:url value="/notice/noticeList"/>"> <i class="fas fa-bullhorn"></i> 공지사항</a>
                    <a class="dropdown-item" href="<c:url value="/stat/storeStat"/>"><i class="fas fa-chart-bar"></i> 자료현황</a>
                    
                     
                    <%-- <a class="dropdown-item" href="<c:url value="/imsi/inquiryWrite"/>?mode=new"><i class="fas fa-comment-dots"></i>문의작성(임시)</a> --%>        
                <%--     <a class="dropdown-item" href="<c:url value="/book/myPage/shoppingCart"/>">장바구니(임시)</a>
                    <a class="dropdown-item" href="<c:url value="/freeBoard/myPage/freeBoardWrite"/>?mode=new">자유게시판 작성(임시)</a>
                    <a class="dropdown-item" href="<c:url value="/myPage/getPurChaseList"/>">구매내역(임시)</a>
                    <a class="dropdown-item" href="<c:url value="/login/regist"/>">회원등록(임시)</a> --%>
                    
                    <!-- 추가 메뉴 항목들 -->
                </div>
            </li>
        </ul>
    </div>
</nav>
