<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!-- bootStrap Bundle TOOLTIP-->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>

<script>

$(document).ready(function () {
    $('[data-bs-toggle="tooltip2"]').tooltip();
});

function modifyInquiry(id){
	location.href = "<c:url value = '/myPage/inquiryWrite'/>?id="+id+"&mode=modify";	
}

function deleteInquiryView(){
	 $('#confirmCancelLayer').show();
	 $('#confirmCancelLayer p').text('삭제하시겠습니까?');
	 
	 $('#confirmButton2').click(function() {
	      $('#confirmCancelLayer').hide();
	      $('#confirmButton2').off('click');      
	      $("#deleteFormInquiry").submit();
	  });
	    
	  deleteLayer(); 
	  return false;

}
</script>

<div class="main-content">
	<div class="sub-title">
		<h2>1:1 문의 </h2>
		<div class = "float-right custom-button">
			<a href="<c:url value = "/myPage/inquiryList"/>">문의목록</a>
		</div>
		<p>오류사항이나 잘못된 곳이 있을시 여기서 작성할수 있습니다.</p>
	</div>
	<form id="deleteFormInquiry" action="<c:url value='/myPage/deleteInquiryView'/>" method="post" style="display: none;">
	    <input type="hidden" name="id" value="${inquiryVO['ID']}">
	</form>
	<div class="Boards-content" style="min-height: 500px;">
		<div class="main-content">
			<div class="Boards-content" style="min-height: 500px;">
				<div class="board-title1">${inquiryVO['TITLE']}</div>
				<div class="board-detail">
					<div class="board-info">
						<span class="board-id">작성자: ${inquiryVO['이름']}</span> 
						<span class="board-date">작성일: <fmt:formatDate value="${inquiryVO['등록일']}" pattern="yyyy-MM-dd"/></span>
						 <span class="board-date">수정일:  <fmt:formatDate value="${inquiryVO['수정일']}" pattern="yyyy-MM-dd"/></span>
						 <c:if test = "${inquiryVO['문의여부'] eq '답변완료'}">
							 <span class="board-id">답변일:  <fmt:formatDate value="${inquiryVO['답변일']}" pattern="yyyy-MM-dd"/></span>
						 </c:if>
						 <span class="board-date">
						    문의여부: <span style="color: ${inquiryVO['문의여부'] eq '문의중' ? 'green' : inquiryVO['문의여부'] eq '답변완료' ? 'red' : 'black'};">
						    			${inquiryVO['문의여부']}
						    		</span>
						</span>

					</div>
					<c:if test="${not empty inquiryVO['IMGNAME']}">
						  <div style="display: flex; justify-content: left; align-items: left;">
		                    <img src="/inquiryImage/${inquiryVO['IMGNAME']}" alt="문의 이미지" id="purChaseImage" class="img-fluid mb-3" style="max-width: 150px; height: auto;">
		                </div>
					</c:if>
					<div class="board-content">
						${inquiryVO['질문']}
					</div>
					<c:if test="${inquiryVO['문의여부'] eq '답변완료' and not empty inquiryVO['답변']}">
					    <div class="answer-box">
							<strong>답변: </strong> 							
					        <p class="answer-text" data-bs-toggle="tooltip2" data-bs-placement="bottom" title="${inquiryVO['답변']}">
					            ${inquiryVO['답변']}
					        </p>
					    </div>
					</c:if>
					
					<c:if test="${inquiryVO['문의여부'] ne '답변완료' and empty inquiryVO['답변']}">
						<div class="board-actions" style="display: flex; justify-content: left; gap: 10px; margin-top: 20px;">
						    <button type="button" class="btn modify-btn" onclick="modifyInquiry('${inquiryVO['ID']}');">수정</button>
						    <button type="button" class="btn delete-btn" onclick="deleteInquiryView();">삭제</button>
						</div>
					</c:if>

				</div>
			</div>
		</div>
	</div>
</div>