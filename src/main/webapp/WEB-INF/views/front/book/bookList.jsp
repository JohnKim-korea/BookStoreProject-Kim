<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!--book search 페이지만들기 -->

<script>
$(document).ready(function() {
	
	 var gubun = "${searchVO['gubun']}";
	 var gubun2 = "${searchVO['gubun2']}";
	 var gubun3 = "${searchVO['gubun3']}";
	
    if (gubun !== null && gubun !== "") {
    	$("input[name='gubun']").each(function() {
    	    if ($(this).val() === gubun) {
    	        $(this).prop('checked', true);  
    	    }
    	 });
    }
    
    if (gubun2 !== null && gubun2 !== "") {
    	$("input[name='gubun2']").each(function() {
    	    if ($(this).val() === gubun2) {
    	        $(this).prop('checked', true);  
    	    }
    	 });
    }
    
    if (gubun3 !== null && gubun3 !== "") {
    	$("input[name='gubun3']").each(function() {
    	    if ($(this).val() === gubun3) {
    	        $(this).prop('checked', true);  
    	    }
    	 });
    }
	
	$("#pageUnit").val("${searchVO['pageUnit']}");
    $("#bookSearchForm #q").val("${searchVO['q']}");
    $("#bookSearchForm #qw").val("${searchVO['qw']}").prop('selected', true); 
    
    
    $('#purChaseModal').on('show.bs.modal', function (e) {
        var button = e.relatedTarget;  
        var bookId = button.dataset.id;  
        var bookTitle = button.dataset.title; 
        var bookSize = button.dataset.size;
        
        document.querySelector("#purChaseModal #bookTitle").textContent = bookTitle;
        document.querySelector("#purChaseModal #totalSize").value = bookSize;
        document.querySelector("#purChaseModal #bookID").value = bookId;
    });
    
});



</script>

<div class="main-content" style = "width:80%; margin: 0 auto;">
    <div class="Boards-content" style="min-height: 500px;">
    <div class="search-bar_sub">
    	  <c:if test="${not empty swrQuery}">
		  <div class="search_swr" title="${swrQuery}">
		 	 결과내검색 : ${swrQuery}
		  </div>	 
		  </c:if>
    
		 <div class="search_result ml-auto">
		    검색결과 : ${totalCount}건
		  </div>
	</div> 	
	<c:if test="${not empty dataList}">	 
		<c:forEach var="item" items="${dataList}">
	        <div class="list-item row">
	        	
	            <!-- 이미지 섹션 -->
	            <div class="col-md-2 image-section" data-id="${item['BOOK_ID']}" data-toggle="modal" data-target="#bookModal">
	             <c:choose>
					<c:when test="${not empty item['IMGNAME']}">
						<img src="/images/${item['IMGNAME']}" alt="도서 이미지" class="img-fluid border">
					</c:when>
					<c:otherwise>
						<img src="<c:url value='/resources/front/images/noImage.png'/>" alt="책 이미지 없음" class="img-fluid border">
					</c:otherwise>
				</c:choose>
	            
	            </div>
	            <!-- 텍스트 섹션 -->
	            <div class="col-md-7 text-section" data-id="${item['BOOK_ID']}" data-toggle="modal" data-target="#bookModal">
	                <h5>${item['TITLE']} <span>출판사: ${item['PUBLISHER']}</span> <span>수량: ${item['수량']}개</span> <span style = "font-weight: bold !important;">가격: <fmt:formatNumber value="${item['PRICE']}" pattern="#,###"/>원</span> </h5>
	                <p>${item['DESCRIPTION']}</p>
	            </div>
	            
	            <!-- 버튼 섹션 -->
	            <c:if test="${not empty member}">
		           <div class="col-md-3 button-section d-flex flex-column align-items-end justify-content-center">
					    <button type="button" class="btn btn-primary mb-2" 
							    data-id="${item['BOOK_ID']}" 
							    data-size="${item['수량']}"
							    data-title=${item['TITLE']}
							    data-toggle="modal"
							    data-target="#purChaseModal" >구매하기</button>
							    						    
					    <button type="button" onclick="shoppingCart('${item['BOOK_ID']}');" class="btn btn-primary">장바구니</button>
					</div>	
				</c:if>
	        </div>
	    </c:forEach>
    </c:if>   
    
    <c:if test="${empty dataList}">	 
    	 <div class="list-item row">
    	 	 <div class="col-md-7 text-section">
	                <p>데이터가 없습니다.</p>
	         </div>
    	 </div>
    </c:if>
		
		<div class="pagination">
			<select class="float-left" id="pageUnit" name="pageUnit" style = "height: 30px; ">
				<option>5</option>
				<option>10</option>
				<option>20</option>
				<option>50</option>
				<option>100</option>
			</select>
			<div class="ml-auto">
	       		<div class="search_result mr-2">
			        검색결과 : ${totalCount}건
			    </div>
			    ${pageing}
		   	</div>
	   </div>
        
    </div>
</div>