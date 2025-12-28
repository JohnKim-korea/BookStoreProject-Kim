<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>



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
				        <form id="bookSearchForm" action="/book/bookList" method="get">
				        	<input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
				        	<input type="hidden" name="gubun" value="${searchVO['gubun']}">
				        	<input type="hidden" name="gubun2" value="${searchVO['gubun2']}">
				        	<input type="hidden" name="gubun3" value="${searchVO['gubun3']}">
				        	
					        <select id = "qw" name = "qw" style = "height: 40px;">
					            <option value="">전체</option>
					            <option value="TITLE">제목</option>
					            <option value="AUTHOR">저자</option>
					            <option value="PUBLISHER">출판사</option>
					            <option value="DESCRIPTION">출판사</option>
					            <option value="ISBN">시리얼넘버</option>
					        </select>				        
					        <input id= "q" name = "q" type="text" placeholder="책 제목, 저자 등을 검색하세요">
					        <button type="submit" ><i class="fas fa-search"></i></button>
				        </form>
				    </div>
			</div>
				
			<div class="container_login">	
	            <tiles:insertAttribute name="content" />
	         </div>   
        </main>
    </div>
    <footer class="footer">
        <tiles:insertAttribute name="footer" />
    </footer>
</body>
</html>