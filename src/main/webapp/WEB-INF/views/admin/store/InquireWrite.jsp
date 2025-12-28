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
});

function inquireSubmit(){
    var answer = $("#답변").val();
    if(!answer){
        alert("답변을 입력해주세요");
        return false;
    }
    return true;
}

</script>

<div class="container">
    <div class="widget-box border mx-auto width-custom">
        <div class="widget-title d-flex justify-content-between align-items-center">
            <span>문의답변 작성</span>
            <button id="toggleBtn1" class="btn btn-link" data-toggle="collapse" data-target="#widgetBody1" aria-expanded="true" aria-controls="widgetBody1">
                <i class="fas fa-chevron-up"></i>
            </button>
        </div>
      <div id="widgetBody1" class="collapse show">
		    <div class="widget-content">
		        <div class="clearfix text-center">
		           <form:form id="inquireForm" action="/admin/store/inquiryWrite" method="post" modelAttribute="InquiryVO" class="needs-validation mb-2" onsubmit="return inquireSubmit()">
					    <form:input path="ID" type="hidden" />
					    
					    <!-- 이미지 표시 -->
					    <c:if test="${not empty InquiryVO['IMGNAME']}">
					        <div style="display: flex; justify-content: center; align-items: center;">
					            <a href="/inquiryImage/${InquiryVO['IMGNAME']}" download="${InquiryVO['IMGNAME']}">
					                <img src="/inquiryImage/${InquiryVO['IMGNAME']}" alt="문의한 이미지" class="img-fluid mb-3" style="width: 50%;">
					            </a>
					        </div>
					    </c:if>
					
					    <div class="form-group row align-items-center">
					        <label class="col-2 col-form-label" for="TITLE">제목:</label>
					        <div class="col-5">
					            <input name="TITLE" type="text" class="form-control" readonly="true" value="${InquiryVO['TITLE']}" />
					        </div>
					    </div>
					
					    <div class="form-group row align-items-center">
					        <label class="col-2 col-form-label" for="createdDate">등록일:</label>
					        <div class="col-3">
					            <fmt:formatDate value="${InquiryVO['등록일']}" pattern="yyyy-MM-dd" var="formattedDate1" />
					            <input class="form-control" value="${formattedDate1}" disabled="disabled" />
					        </div>
					        
					        <label class="col-2 col-form-label" for="createdDate2">수정일:</label>
					        <div class="col-3">
					            <fmt:formatDate value="${InquiryVO['수정일']}" pattern="yyyy-MM-dd" var="formattedDate2" />
					            <input class="form-control" value="${formattedDate2}" disabled="disabled" />
					        </div>
					    </div>
					
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="질문">질문:</label>
					        <div class="col-10">
					            <form:textarea path="질문" class="form-control" disabled="disabled" readonly="true"/>
					        </div>
					    </div>
					
					    <div class="form-group row align-items-center">
					        <label class="col-2 col-form-label" for="이름">작성자:</label>
					        <div class="col-3">
					            <input id="이름" type="text" class="form-control" disabled="disabled" value="${InquiryVO['이름']}" />
					        </div>
					
					        <label class="col-2 col-form-label" for="문의여부">문의여부:</label>
					        <div class="col-3">
					            <input id="문의여부" type="text" class="form-control" disabled="disabled" value="${InquiryVO['문의여부']}" />
					        </div>
					    </div>
					
					    <c:if test="${not empty InquiryVO['답변일'] && not empty InquiryVO['답변자']}">
					  	  <div class="form-group row align-items-center">
						        <label class="col-2 col-form-label" for="답변자">답변자:</label>
						        <div class="col-3">
						            <c:choose>
									    <c:when test="${InquiryVO['답변자'] == 'ROLE_시스템관리자'}">
									        <input id="이름" type="text" class="form-control" disabled="disabled" value="시스템관리자" />
									    </c:when>
									    <c:when test="${InquiryVO['답변자'] == 'ROLE_일반관리자'}">
									        <input id="이름" type="text" class="form-control" disabled="disabled" value="일반관리자" />
									    </c:when>
									    <c:otherwise>
									        <input id="이름" type="text" class="form-control" disabled="disabled" value="${InquiryVO['답변자']}" />
									    </c:otherwise>
									</c:choose>						            
						        </div>	        
					            <label class="col-2 col-form-label" for="createdDate3">답변일:</label>
					            <div class="col-3">
					                <fmt:formatDate value="${InquiryVO['답변일']}" pattern="yyyy-MM-dd" var="formattedDate3" />
					                <input class="form-control" value="${formattedDate3}" disabled="disabled" />
					            </div>
					        </div>
					    </c:if>
					
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="답변">답변:</label>
					        <div class="col-10">
					            <form:textarea path="답변" class="form-control" style = "height: 150px;"/>
					        </div>
					    </div>
					
					    <button type="submit" class="btn btn-primary">작성</button>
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