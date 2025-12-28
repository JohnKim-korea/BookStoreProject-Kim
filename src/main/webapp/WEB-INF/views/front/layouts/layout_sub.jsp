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
	        <div class="search-section">
			    <div class="site-title">도서 목록 검색창</div>
			    <div class="search-bar">
			        <form id="bookSearchForm" action="/book/bookList" method="get" onsubmit="return goBookSearch();">
			        	<span>결과내검색</span>
			        	<input type="hidden" name="searchQuery" value="${searchVO['searchQuery']}"> <!-- 결과 내 검색 -->
			        	<input type="checkbox" id="swr" name="swr">
			        	
				        <select id = "qw" name = "qw" style = "height: 40px;">
				            <option value="">전체</option>
				            <option value="TITLE">제목</option>
				            <option value="AUTHOR">저자</option>
				            <option value="PUBLISHER">출판사</option>
				            <option value="DESCRIPTION">내용</option>
				            <option value="ISBN">시리얼넘버</option>
				        </select>				        
				        <input id= "q" name = "q" type="text" placeholder="책 제목, 저자 등을 검색하세요">
				        <button type="submit" ><i class="fas fa-search"></i></button>
			        </form>
			    </div>
			</div>
			
			<div class="container_sub">
			<div class="sidebar">
				 <c:choose>
				 	<c:when test="${fn:contains(currentURI,'/myPage')}">
				 			<div class="sidebar-item <c:if test = "${fn:contains(currentURI,'/myhome')}">active</c:if> "><a href="/login/myPage/myhome">마이페이지</a></div>
				 	  		<div class="sidebar-item <c:if test = "${  fn:contains(currentURI,'/myPage/freeBoardList') 
				 	  												|| fn:contains(currentURI,'/myPage/freeBoardWrite') 
				 	  												|| fn:contains(currentURI,'/myPage/freeBoardView')}">active</c:if> "><a href="<c:url value='/freeBoard/myPage/freeBoardList'/>">나의 자유게시판</a></div>
					        <div class="sidebar-item <c:if test = "${fn:contains(currentURI,'/getPurChaseList')}">active</c:if> "><a href="/myPage/getPurChaseList">구매내역</a></div>
							<div class="sidebar-item <c:if test="${fn:contains(currentURI, '/shoppingCart')}">active</c:if>"><a href="/book/myPage/shoppingCart">나의 장바구니</a></div>
							<div class="sidebar-item <c:if test="${ 	fn:contains(currentURI, '/inquiryList') 
																	 || fn:contains(currentURI, '/inquiryWrite')
																 	 || fn:contains(currentURI, '/InquiryView') }">active</c:if>"><a href="/myPage/inquiryList">1:1문의하기</a></div>
				    </c:when>
				    <c:otherwise>			    
					        <div class="sidebar-item <c:if test = "${fn:contains(currentURI,'/freeBoardList') || fn:contains(currentURI,'/freeBoardView') }">active</c:if> "><a href="/freeBoard/freeBoardList">자유게시판</a></div>
					        <div class="sidebar-item <c:if test = "${fn:contains(currentURI,'/storeStat')}">active</c:if> "><a href="/stat/storeStat">자료현황</a></div>
					        <div class="sidebar-item <c:if test = "${fn:contains(currentURI,'/noticeList') || fn:contains(currentURI,'/noticeView') }">active</c:if> "><a href="/notice/noticeList">공지사항</a></div>
					        <div class="sidebar-item <c:if test = "${fn:contains(currentURI,'/bookList') || fn:contains(currentURI,'/bookView') }">active</c:if> "><a href="/book/bookList">도서목록</a></div>
				    </c:otherwise>
		  		</c:choose>
	  		</div> 
	  		
	            <tiles:insertAttribute name="content" />
	         </div>   
        </main>
    </div>
    <footer class="footer">
        <tiles:insertAttribute name="footer" />
    </footer>
</body>
</html>