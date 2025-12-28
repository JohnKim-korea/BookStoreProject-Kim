<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>    
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<script type="text/javascript">

$(document).ready(function() {
	$("#changePassword").on("click",function(event){
		 $("#currentPassword").val(''); 
	     $("#newPassword").val('');      
	     $("#confirmPassword").val(''); 
	});
});


function goSubmit() {
    return true;
}

//checkValidity()는 폼이 유효한지 확인만 하지만, 에러 메시지를 사용자에게 보여주지않음 
//reportValidity()는 폼이 유효하지 않으면 에러 메시지를 사용자에게 보여줌
// 위 함수들은 이와 같은 속성 여부에 반응함 
// required, pattern, min, max, minlength, maxlength, type="email", type="number" 등


function submitChangePassword() {
    const form = document.getElementById('changePasswordForm');
    const newPassword = document.getElementById('newPassword').value;
    const confirmPassword = document.getElementById('confirmPassword').value;
    
    if (newPassword !== confirmPassword) {
        alert('새 비밀번호와 비밀번호 확인이 일치하지 않습니다.');
        return false;
    }

    if (form.checkValidity()) {
        $.blockUI({message: '<div><img src="' + '<c:url value="/resources/admin/images/Loading.gif"/>' + '" width="50px"/></div>'});
        $.ajax({
            url: '/admin/account/updateAccountPassword',
            method: 'POST',
            data: $(form).serialize(),
            success: function(response) {
                alert(response);
                $('#changePasswordModal').modal('hide');
                $('#changePwButton').off();
                self.location.reload();
            },
            error: function(xhr, status, error) {
                alert(xhr + " : " + status + " : " + error);
            },
            complete: function() {
                $.unblockUI();
            }
        });
    } else {
        form.reportValidity();
    }
}
</script> 

<div class="container">
    <div class="widget-box border mx-auto width-custom">
        <div class="widget-title d-flex justify-content-between align-items-center">
            <span>계정 수정</span>
            <button id="toggleBtn1" class="btn btn-link" data-toggle="collapse"
                data-target="#widgetBody1" aria-expanded="true"
                aria-controls="widgetBody1">
                <i class="fas fa-chevron-up"></i>
            </button>
        </div>
        <div id="widgetBody1" class="collapse show">
            <div class="widget-content" style="margin-left: 17%;">
                <div class="clearfix text-center">
                    <!-- form 태그 사용 -->
           			<form:form id="updateAccount" action="/admin/account/updateAccount" method="post" modelAttribute="adminVO" class="needs-validation" onsubmit="return goSubmit();">					
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="username">아이디 :</label>
					        <div class="col-6">
					            <form:input path="username" type="text" class="form-control" readonly="true"/>
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="name">이름 :</label>
					        <div class="col-6">
					            <form:input path="name" type="text" class="form-control" placeholder="이름을 입력하세요" required="true"/>
					            <div class="invalid-feedback">
					                이름을 입력해주세요.
					            </div>
					        </div>
					    </div>                               
					   
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="전화번호" style="white-space: nowrap;">전화번호 :</label>
					        <div class="col-6">
					            <form:input path="전화번호" type="text" class="form-control" placeholder="전화번호를 입력하세요" required="true"/>
					            <div class="invalid-feedback">
					               전화번호를 입력해주세요
					            </div>                      
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="email">이메일 :</label>
					        <div class="col-6">
					            <form:input path="email" type="email" class="form-control" placeholder="이메일을 입력하세요"/>
					        </div>
					    </div>
					    
						<div class="form-group row">
							<label class="col-2 col-form-label" for="email">비밀번호 :</label>
							<div style = "margin-left: 2%;">
								<button id="changePassword" class="btn btn-navy" type="button" data-toggle="modal" data-target="#changePasswordModal">비밀번호 변경</button>
						    </div>
						</div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="권한">권한 :</label>
					        <div class="col-6">
					          <form:input type="hidden" path="권한" class="form-control"/>  
								<c:choose>
								    <c:when test="${'ROLE_시스템관리자' eq adminVO['권한']}">
								        <input class="form-control" value="시스템관리자" readonly="true"/>  
								    </c:when>
								    <c:when test="${'ROLE_일반관리자' eq adminVO['권한']}">
								        <input class="form-control" value="일반관리자" readonly="true"/>  
								    </c:when>
								    <c:otherwise>
								        <input class="form-control" value="기타" readonly="true"/>
								    </c:otherwise>
								</c:choose>
					        </div>
					    </div>
					    
					     <div class="form-group row">
					        <label class="col-2 col-form-label" for="등록일" style="white-space: nowrap;">등록일 :</label>
					        <div class="col-6">
					       		<form:input path="등록일" type="hidden" class="form-control" readonly="true"/>
					        	<fmt:formatDate value="${adminVO['등록일']}" pattern="yyyy-MM-dd:HH시mm분ss초" var="formattedDate1" />
					        	<input class="form-control" value="${formattedDate1}" readonly="true"/>  				        	     							 
					        </div>
					    </div>
					    
					     <div class="form-group row">
					        <label class="col-2 col-form-label" for="수정일" style="white-space: nowrap;">수정일 :</label>
					        <div class="col-6">
					        	<form:input path="수정일" type="hidden" class="form-control" readonly="true"/>
					        	<fmt:formatDate value="${adminVO['수정일']}" pattern="yyyy-MM-dd:HH시mm분ss초" var="formattedDate2" />
					        	<input class="form-control" value="${formattedDate2}" readonly="true"/>  		                  
					        </div>
					    </div>
					    
				    	<div style = "margin-right: 25%;">
					    	<button type="submit" class="btn btn-primary">수정</button>
					    </div>
					    
					    
					    <c:if test="${not empty write_ok_message}">
						    <div class="alert alert-success" style = "margin-right: 25%; margin-top: 3%;">
						        ${write_ok_message}
						    </div>
						</c:if>
						
						<c:if test="${not empty write_error_message}">
						    <div class="alert alert-danger" style = "margin-right: 25%;">
						        ${write_error_message}
						    </div>
						</c:if>
				</form:form>
                </div>
            </div>
        </div>
    </div>
</div>
