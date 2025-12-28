<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div class="main-content">
	<div class="sub-title">
		<h2>공지사항 </h2>
		<div class = "float-right custom-button">
			<a href="<c:url value = "/notice/noticeList"/>">목록</a>
		</div>
		<p>웹사이트의 여러 알림사항들을 볼수있는곳입니다. </p>
	</div>
	<div class="Boards-content" style="min-height: 500px;">
		<div class="main-content">
			<div class="Boards-content" style="min-height: 500px;">
				<div class="board-title1">${noticeVO['TITLE']}</div>
				<div class="board-detail">
					<div class="board-info">
						<span class="board-id">작성자: ${noticeVO['저자']}</span> 
						<span class="board-date">작성일: <fmt:formatDate value="${noticeVO['등록일']}" pattern="yyyy-MM-dd"/></span>
						 <span class="board-date">수정일:  <fmt:formatDate value="${noticeVO['수정일']}" pattern="yyyy-MM-dd"/></span> 
						 <span class="board-views">조회수: ${noticeVO['조회수']}</span>
					</div>
					<div class="board-content">
						${noticeVO['CONTENT']}
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
