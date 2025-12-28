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
			        	<input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
			        	<input type="hidden" name="gubun" value="${searchVO['gubun']}">
			        	<input type="hidden" name="gubun2" value="${searchVO['gubun2']}">
			        	<input type="hidden" name="gubun3" value="${searchVO['gubun3']}">
			        	<input type="hidden" name="searchQuery" value="${searchVO['searchQuery']}"> <!-- 결과 내 검색 -->
			        	결과내검색
			        	<input type="checkbox" id="swr" name="swr" <c:if test="${searchVO['swr'] == 'true'}">checked</c:if>>
			        	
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
				<div class="search-sidebar"> <!-- 검색-사이드바 -->
				    <h3 class="search-sidebar-title">도서 종류</h3>
				    <ul class="search-sidebar-options search-list-group">                 
				        <!-- 대분류 -->
				        <li class="search-sub-title">대분류</li>
				        <c:forEach var="gubun" items="${gubunList}" varStatus="rowStatus">
				            <li class="search-list-group-item">
				                <label class="search-form-check-label">
				                    <input type="checkbox" class="search-form-check-input"
				                        id="gubun_${rowStatus.index}" name="gubun" value="${gubun}">
				                    ${gubun}
				                </label>
				            </li>                 
				        </c:forEach>
				        
				        <!-- 중분류 -->
				        <c:if test="${not empty gubun2List}">
				            <li class="search-sub-title">중분류</li>
				            <c:forEach var="gubun2" items="${gubun2List}" varStatus="rowStatus">
				                <li class="search-list-group-item">
				                    <label class="search-form-check-label">
				                        <input type="checkbox" class="search-form-check-input"
				                            id="gubun2_${rowStatus.index}" name="gubun2" value="${gubun2}">
				                        ${gubun2}
				                    </label>
				                </li>                 
				            </c:forEach>
				        </c:if>  
				        
				        <!-- 세분류 -->
				        <c:if test="${not empty gubun3List}">
				            <li class="search-sub-title">세분류</li>
				            <c:forEach var="gubun3" items="${gubun3List}" varStatus="rowStatus">
				                <li class="search-list-group-item">
				                    <label class="search-form-check-label">
				                        <input type="checkbox" class="search-form-check-input"
				                            id="gubun3_${rowStatus.index}" name="gubun3" value="${gubun3}">
				                        ${gubun3}
				                    </label>
				                </li>                 
				            </c:forEach>
				        </c:if>  
				    </ul>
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