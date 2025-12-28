<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<script>
function updateMyPage(){
	 $('#confirmCancelLayer').show();
     $('#confirmCancelLayer p').text('사용자 정보를 수정하시겠습니까?');

     $('#confirmButton2').off('click').on('click', function() {
    	    $('#confirmCancelLayer').hide();
    	    $("#updateMyPageForm").submit();
      });
     deleteLayer();
}

function goSeccesion (){
	 $('#confirmCancelLayer').show();
     $('#confirmCancelLayer p').text('회원탈퇴를 하시겠습니까?');

     $('#confirmButton2').off('click').on('click', function() {
    	    $('#confirmCancelLayer').hide();
    	    $("#seccesionForm").submit();
      });
     deleteLayer();
}
</script>
<form id="seccesionForm" action = "${pageContext.request.contextPath}/login/Seccesion" method="POST" style="display: none;">
</form>

<div class="main-content">
	<div class="sub-title">
		<h2>마이페이지</h2>
		<p>내 정보를 수정 및 회원 탈퇴를 하는 페이지입니다.</p>
	</div>
	<div class="Boards-content" style="min-height: 500px;">
		<form:form id="updateMyPageForm" action="${pageContext.request.contextPath}/login/myPage/myUpdate" method="POST" class="regist-form" modelAttribute="memberVO">
			<form:input type = "hidden" path="USER_ID"/> 
			<div class="regist-form-group row">
	            <label for="EMAIL" class="col-1 regist-label">이메일</label>
	            <div class="col-9">
	                <form:input path="EMAIL" class="regist-input" readonly="true" style ="background-color:#e9ecef;"/>
	            </div>
	        </div>
	        <div class="regist-form-group row">
	            <label for="NICKNAME" class="col-1 regist-label">닉네임</label>
	            <div class="col-9">
	                <form:input path="NICKNAME" class="regist-input" placeholder="닉네임을 입력해주세요" required="true" />
	            </div>
	        </div>
			<div class="regist-form-group row">
				<label for="ADDRESS" class="col-1 regist-label">주소</label>
				<div class="col-9">
					<form:input path="ADDRESS" class="regist-input" placeholder="주소를 입력해주세요" required="true" />
					<small class="form-text text-danger">※주소는 배송지이므로 정확하게 기입해주세요.</small>
				</div>
			</div>
			<div class="regist-form-group" style = "white-space: nowrap; padding-top: 20px;">
	            <button type="button" onclick="updateMyPage();" class="regist-btn" style="background-color: navy !important; width: 41%;">수정하기</button>
	            <button type="button" onclick="goSeccesion();" class="regist-btn" style="background-color: #dc3545 !important; width: 41%;">회원탈퇴</button>
	        </div>
		</form:form>
	</div>
</div>
