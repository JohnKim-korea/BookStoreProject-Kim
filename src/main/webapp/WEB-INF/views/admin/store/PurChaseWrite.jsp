<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%> 

<script>
$(document).ready(function() {
	if("${not empty write_ok_message}" != null && "${not empty write_ok_message}" != ''){
		  opener.location.reload();
	}
	
	/* if ("${purChaseVO['RECEIPT']}" === "F" || "${purChaseVO['RECEIPT']}" === "R" ) {
		$("#RECEIPT").prop("disabled", true);
	    $("#PROBLEM").attr("readonly", true);
	} */
	
});
</script>

<div class="container">
    <div class="widget-box border mx-auto width-custom">
        <div class="widget-title d-flex justify-content-between align-items-center">
            <span>구매내역 수정</span>
            <button id="toggleBtn1" class="btn btn-link" data-toggle="collapse" data-target="#widgetBody1" aria-expanded="true" aria-controls="widgetBody1">
                <i class="fas fa-chevron-up"></i>
            </button>
        </div>
      <div id="widgetBody1" class="collapse show">
		    <div class="widget-content">
		        <div class="clearfix text-center">
		            <form:form action="/admin/store/purChaseWrite" method="post" modelAttribute="purChaseVO" class="needs-validation mb-2">
		                <form:input path="P_ID" type="hidden" />
		                
		                <!-- 이미지 표시 -->
		                <div style="display: flex; justify-content: center; align-items: center;">
		                    <c:if test="${not empty purChaseVO['p_IMGNAME']}">
		                        <img src="/images/${purChaseVO['p_IMGNAME']}" alt="구매한 책 이미지" class="img-fluid mb-3" style = "width: 50%;">
		                    </c:if>
		                    <c:if test="${empty purChaseVO['p_IMGNAME']}">
		                        <img src="<c:url value='/resources/front/images/noImage.png'/>" alt="구매한 책 이미지 없음" class="img-fluid mb-3">
		                    </c:if>
		                </div>
		
		                <!-- 책 제목 -->
		                <div class="form-group row align-items-center">
		                    <label class="col-2 col-form-label" for="BOOK_TITLE">책 제목 :</label>
		                    <div class="col-5">					            
		                        <input id="BOOK_TITLE" type="text" class="form-control" disabled="disabled" value="${purChaseVO['BOOK_TITLE']}"/>
		                    </div>
		                </div>
		
		                <!-- 구매자 및 전화번호 -->
		                <div class="form-group row align-items-center">
		                    <label class="col-2 col-form-label" for="author">구매자 :</label>
		                    <div class="col-3">
		                        <input id="이름" type="text" class="form-control" disabled="disabled" value="${purChaseVO['이름']}"/>
		                    </div>
		                    <label class="col-2 col-form-label" for="views">전화번호 :</label>
		                    <div class="col-3">
		                        <input id="전화번호" type="text" class="form-control" disabled="disabled" value="${purChaseVO['전화번호']}"/>
		                    </div>
		                </div>
		
		                <!-- 구매일시 -->
		                <div class="form-group row align-items-center">
		                    <label class="col-2 col-form-label" for="createdDate">구매일시 :</label>
		                    <div class="col-3">
		                       <fmt:formatDate value="${purChaseVO['p_DATE']}" pattern="yyyy-MM-dd" var="formattedDate1" />
						        <input class="form-control" value="${formattedDate1}" disabled="disabled"/>
		                    </div>
		                    
		                    <label class="col-2 col-form-label" for="views">구매갯수 :</label>
		                    <div class="col-3">
		                        <input id="P_SIZE" type="text" class="form-control" disabled="disabled" value="${purChaseVO['p_SIZE']}개"/> 
		                    </div>
		                </div>
		                
		
		                <!-- 접수현황 -->
		                <div class="form-group row align-items-center">
		                 <label class="col-2 col-form-label" for="views">시리얼넘버 :</label>
		                    <div class="col-3">
		                    	<input id="p_ISBN" type="text" class="form-control" disabled="disabled" value="${purChaseVO['p_ISBN']}"/> 
		                    </div>
		                
		                    <label class="col-2 col-form-label" for="createdDate">접수현황 :</label>
		                    <div class="col-3">
		                        <form:select path="RECEIPT" class="mr-3">
		                            <form:option value="">전체</form:option>       
			                          	<form:option value="Y">접수완료</form:option>
			                            <form:option value="N">접수중</form:option>
			                            <form:option value="P">문제발생</form:option>
		                            <c:if test="${purChaseVO['RECEIPT'] eq 'F' || purChaseVO['RECEIPT'] eq 'R'}">
			                            <form:option value="F">처리완료</form:option>
			                            <form:option value="R">환불</form:option>
		                            </c:if>
		                        </form:select>
		                    </div>
		                </div>
		
		                <!-- 원인 -->
		                <div class="form-group row">
		                    <label class="col-2 col-form-label" for="CONTENT">원인 :</label>
		                    <div class="col-10">
		                        <form:textarea path="PROBLEM"  class="form-control" placeholder="문제원인을 입력하세요"/>
		                        <div class="invalid-feedback">문제내용을 입력해주세요.</div>
		                    </div>
		                </div>
		
		                <!-- 버튼 -->
		                <c:if test="${purChaseVO['RECEIPT'] ne 'F'}">
		               		 <button type="submit" class="btn btn-primary">수정</button>
		                </c:if>
		                <button type="button" class="btn btn-secondary" onclick="window.close();">닫기</button>
		            </form:form>
		            
		            <!-- 메세지 -->
					<c:if test="${not empty write_ok_message}">
					    <div class="alert alert-success">${write_ok_message}</div>
					</c:if>
					
					<c:if test="${not empty write_error_message}">
					    <div class="alert alert-danger">${write_error_message}</div>
					</c:if>
		        </div>
		    </div>
	  </div>
    </div>
</div>