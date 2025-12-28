<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<script>
    // 필요 시 자바스크립트 코드 추가
</script>
<!-- 로그아웃 기능 만들고 일부 로그인했을때 -->
<div class="regist-main-content">
    <h2 class="regist-title">회원 등록</h2>
    <form:form id="registerForm" action="/login/regist" method="POST" class="regist-form" modelAttribute="memberVO">
    	<form:input type = "hidden" path="USER_ID"/> 
    	<form:input type = "hidden" path="로그인"/> 
    
        <div class="regist-form-group row">
            <label for="name" class="col-2 regist-label">이름 <span class="regist-required">*</span></label>
            <div class="col-9">
                <form:input path="NAME"  class="regist-input" placeholder="이름을 입력하세요" required="true" />
            </div>
        </div>

        <div class="regist-form-group row">
            <label for="email" class="col-2 regist-label">이메일 <span class="regist-required">*</span></label>
            <div class="col-9">
                <form:input path="EMAIL" class="regist-input" placeholder="이메일을 입력하세요" required="true" readonly="true"/>
            </div>
        </div>

        <div class="regist-form-group row">
            <label for="phone" class="col-2 regist-label">전화번호 <span class="regist-required">*</span></label>
            <div class="col-9">
                <form:input path="전화번호" class="regist-input" placeholder="-없이 입력해주세요" required="true" />
            </div>
        </div>

        <div class="regist-form-group row">
            <label for="nickname" class="col-2 regist-label">닉네임 <span class="regist-required">*</span></label>
            <div class="col-9">
                <form:input path="NICKNAME" class="regist-input" placeholder="닉네임을 입력해주세요" required="true" />
            </div>
        </div>

		<div class="regist-form-group row">
		    <label for="address" class="col-2 regist-label">주소 <span class="regist-required">*</span></label>
		    <div class="col-9">
		        <form:input path="ADDRESS" class="regist-input" placeholder="주소를 입력해주세요" required="true" />
		        <small class="form-text text-danger">※주소는 배송지이므로 정확하게 입력해주세요.</small>
		    </div>
		</div>


        <div class="regist-form-group row">
            <label for="birth" class="col-2 regist-label">생년월일 <span class="regist-required">*</span></label>
            <div class="col-9">
                <form:input path="BIRTH" class="regist-input" placeholder="생년월일을 입력해주세요 ex)19980420" required="true" />
            </div>
        </div>

        <div class="regist-form-group row">
            <label for="GENDER" class="col-2 regist-label">성별</label>
            <div class="col-9" style="margin-top: 5px; ">
                <form:radiobutton class="mr-2" path="GENDER" id="genderMale" value="남자" label="남자" required="true" />
                <form:radiobutton class="mr-2" path="GENDER" id="genderFemale" value="여자" label="여자" required="true" />
                <form:radiobutton class="mr-2" path="GENDER" id="genderCenter" value="기타" label="기타" required="true" />
            </div>
        </div>

        <div class="regist-form-group">
            <button type="submit" class="regist-btn">등록하기</button>
        </div>
    </form:form>
</div>
