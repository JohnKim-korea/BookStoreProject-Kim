<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div class="main-content">
	<div class="sub-title">
		<h2>자유게시판 </h2>
		<div class = "float-right custom-button">
			<a href="<c:url value = "/freeBoard/freeBoardList"/>">목록</a>
		</div>
		<p>자유롭게 자신의 생각을 어필하는 곳입니다. </p>
	</div>
	<div class="Boards-content" style="min-height: 500px;">
		<div class="main-content">
			<div class="Boards-content" style="min-height: 500px;">
				<div class="board-title1">${freeBoardVO['TITLE']}</div>
				<div class="board-detail">
					<div class="board-info">
						<span class="board-id">작성자: ${freeBoardVO['이름']}</span> 
						<span class="board-date">작성일: <fmt:formatDate value="${freeBoardVO['등록일']}" pattern="yyyy-MM-dd"/></span>
						 <span class="board-date">수정일:  <fmt:formatDate value="${freeBoardVO['수정일']}" pattern="yyyy-MM-dd"/></span> 
						 <span class="board-views">조회수: ${freeBoardVO['조회수']}</span>
					</div>
					<div class="board-content">
						${freeBoardVO['CONTENT']}
					</div>
				</div>
			</div>
		</div>

	</div>
</div>
