<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<script>
$(document).ready(function() {

});
</script>
<!-- 검색 바 -->
<div class="container my-5">
    <form class="mainSearch" action="/book/bookList" method="get">
        <select id="qw" name="qw">
            <option value="">전체</option>
            <option value="TITLE">제목</option>
            <option value="AUTHOR">저자</option>
            <option value="PUBLISHER">출판사</option>
            <option value="DESCRIPTION">출판사</option>
            <option value="ISBN">시리얼넘버</option>
        </select>
        <input id="q" name="q" type="text" placeholder="책 제목, 저자 등을 검색하세요" aria-label="책 검색">
        <button type="submit">검색</button>
    </form>
</div>



<!-- 자유게시판 및 공지사항 섹션 -->
<div class="container my-5">
    <div class="row">
        <!-- 자유게시판 섹션 -->
        <div class="col-md-6">
            <h2 class="slide-title text-center">자유게시판</h2>
            <div class="swiper-container">
                <div class="swiper-wrapper">
                    <c:if test="${not empty selectTop10Board}">
	                	<c:forEach var="item" items="${selectTop10Board}" varStatus="rowStatus">
	                	 	<div class="swiper-slide"><a style="color: white;" href="/freeBoard/freeBoardView?id=${item['ID']}">${item['TITLE']}</a></div>
	                  	</c:forEach>
                  	</c:if>
                  	<c:if test="${empty selectTop10Board}">
                  		 <c:forEach var="i" begin="1" end="5">
	                        <div class="swiper-slide no-notice">- -</div>
	                    </c:forEach>
                  	</c:if>         
                </div>
            </div>
        </div>

        <!-- 공지사항 섹션 -->
        <div class="col-md-6">
            <h2 class="slide-title text-center">공지사항</h2>
            <div class="swiper-container">
                <div class="swiper-wrapper">
                	<c:if test="${not empty getNoticeTop10}">
	                	<c:forEach var="item" items="${getNoticeTop10}" varStatus="rowStatus">
	                	 	<div class="swiper-slide"><a style="color: white;" href="/notice/noticeView?id=${item['ID']}">${item['TITLE']}</a></div>
	                  	</c:forEach>
                  	</c:if>
                  	<c:if test="${empty getNoticeTop10}">
                  		 <c:forEach var="i" begin="1" end="5">
	                        <div class="swiper-slide no-notice">- -</div>
	                    </c:forEach>
                  	</c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 추천 도서 섹션 -->
<c:if test="${not empty getSuggestBook}">
<div class="container my-5">
    <h2 class="text-center mb-4">추천 도서</h2>
    <div class="swiper2-container">
        <div class="swiper-wrapper">           
            <c:forEach var="item" items="${getSuggestBook}" varStatus="rowStatus">
                <div class="swiper-slide" data-id="${item['BOOK_ID']}" data-toggle="modal" data-target="#bookModal">
                    <div class="card mb-3 shadow-sm">
                    <c:choose>
					    <c:when test="${not empty item['IMGNAME']}">
					        <img src="/images/${item['IMGNAME']}" alt="책 이미지">
					    </c:when>
					    <c:otherwise>
					        <img src="<c:url value='/resources/front/images/noImage.png'/>" alt="책 이미지 없음">
					    </c:otherwise>
					</c:choose>
                        <div class="card-body">
                            <h3 class="card-title">${item['TITLE']}</h3>
                            <p class="card-text">저자: ${item['AUTHOR']}</p>
                            <p class="card-text">가격: <fmt:formatNumber value="${item['PRICE']}" pattern="#,###"/>원</p>
                            <c:if test="${not empty member}">
	                            <div class="d-flex justify-content-between align-items-center">
	                                <a href="javascript:void(0)" onclick="shoppingCart('${item['BOOK_ID']}')" class="btn btn-primary btn-sm" style = "white-space: nowrap;">장바구니 추가</a>
	                            </div>
                            </c:if>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
               
        <!-- 추가적인 내비게이션 버튼 -->
        <div class="swiper2-button-next"></div>
        <div class="swiper2-button-prev"></div>
        <div class="swiper2-pagination"></div>
    </div>
</div>
</c:if>


<div class="board-section">
   <div class="board-1 board-large">
	    <div class="board-header"><i class="fas fa-bell"></i> 자유게시판 
		   <div class="ml-auto">
			    <a href="<c:url value='/freeBoard/freeBoardList'/>" class="plus">+</a>
			</div>
		</div>
	    <div class="board-main-content">  
	     <c:if test="${not empty selectTop2Board}">
	     	<c:forEach var = "item" items="${selectTop2Board}" varStatus="rowStatus">
	     	<div class="post">
	     	<a style = "color:black;"href="/freeBoard/freeBoardView?id=${item['ID']}">
		            <div class="post-title">${item['TITLE']}</div>
		            <div class="post-body">${item['CONTENT']}</div>
	        </a>
	        </div>
	     	</c:forEach>
	     </c:if>   
	     <c:if test="${empty selectTop2Board}">   
	     	게시물이 존재하지 않습니다.
	     </c:if>   
	    </div>
	</div>


    <div class="board-2 board-small">
        <div class="board-header"><i class="fas fa-bullhorn"></i> 공지사항
           <div class="ml-auto">
			    <a href="<c:url value='/notice/noticeList'/>" class="plus">+</a>
			</div>
        </div>
        <c:if test = "${not empty getNoticeTop5}">
	       <ul class="board-list">
	        	<c:forEach var = "item" items="${getNoticeTop5}" varStatus="rowStatus">
	        		 <li class="board-item"><a style="color: black;" href="/notice/noticeView?id=${item['ID']}">${item['TITLE']}</a></li>
	        	</c:forEach>
	       </ul>
        </c:if>
        <c:if test = "${empty getNoticeTop5}">
       		 게시물이 존재하지 않습니다.
        </c:if>
    </div>
</div>






