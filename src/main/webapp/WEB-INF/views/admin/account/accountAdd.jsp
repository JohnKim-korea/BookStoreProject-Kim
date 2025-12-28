<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>    
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%> 

<script>
$(document).ready(function() {
	if("${not empty write_ok_message}" != null && "${not empty write_ok_message}" != ''){
		  opener.location.reload();
	}
});


function goSubmit() {
    var password = '1234';
    document.getElementById('password').value = password;
    return true;
}
</script>    
    
<div class="container">
    <div class="widget-box border mx-auto width-custom">
        <div class="widget-title d-flex justify-content-between align-items-center">
            <span>계정 등록</span>
            <button id="toggleBtn1" class="btn btn-link" data-toggle="collapse"
                data-target="#widgetBody1" aria-expanded="true"
                aria-controls="widgetBody1">
                <i class="fas fa-chevron-up"></i>
            </button>
        </div>
        <div id="widgetBody1" class="collapse show">
            <div class="widget-content">
                <div class="clearfix text-center">
                    <!-- form:form 태그 사용 -->
           			<form:form action="/admin/account/addAccount" method="post" modelAttribute="accountVO" class="needs-validation" onsubmit="return goSubmit();">
						<form:input path="password" id="password" type="hidden"/>	
						
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="username">아이디 :</label>
					        <div class="col-9">
					            <form:input path="username" id="username" type="text" class="form-control" placeholder="아이디를 입력하세요" required="true"/>
					            <div class="invalid-feedback">
					                아이디를 입력해주세요.
					            </div>
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="name">이름 :</label>
					        <div class="col-9">
					            <form:input path="name" id="name" type="text" class="form-control" placeholder="이름을 입력하세요" required="true"/>
					            <div class="invalid-feedback">
					                이름을 입력해주세요.
					            </div>
					        </div>
					    </div>                                
					   
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="전화번호" style="white-space: nowrap;">전화번호 :</label>
					        <div class="col-9">
					            <form:input path="전화번호" id="전화번호" type="text" class="form-control" placeholder="전화번호를 입력하세요"/>                      
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="email">이메일 :</label>
					        <div class="col-9">
					            <form:input path="email" id="email" type="email" class="form-control" placeholder="이메일을 입력하세요"/>
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="권한">권한 :</label>
					        <div class="col-9">
					            <form:select path="권한" id="권한" class="form-control" required="true" style="height: 40px;">
					                <option value="" disabled selected>권한을 선택하세요</option>
					                <option value="ROLE_시스템관리자">시스템관리자</option>
					                <option value="ROLE_일반관리자">일반관리자</option>
					            </form:select>
					            <div class="invalid-feedback">
					                권한을 선택해주세요.
					            </div>
					        </div>
					    </div>
				    
					    <button type="submit" class="btn btn-primary">등록</button>
					    <button type="button" class="btn btn-secondary" onclick="window.close();">닫기</button>
				</form:form>
				
					<!-- 메세지 -->
					<c:if test="${not empty write_ok_message}">
					    <div class="alert alert-success">
					        ${write_ok_message}
					    </div>
					</c:if>
					
					<c:if test="${not empty write_error_message}">
					    <div class="alert alert-danger">
					        ${write_error_message}
					    </div>
					</c:if>
                </div>
            </div>
        </div>
    </div>
</div>
