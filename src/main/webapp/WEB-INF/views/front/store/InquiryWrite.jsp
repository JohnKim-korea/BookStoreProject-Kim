<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<script>
$(document).ready(function() {
	if("${write_ok_message}" != null && "${write_ok_message}" != ''){
		$('#confirmationLayer').show();
		$('#confirmationLayer p').text('${write_ok_message}');
		
		$('#confirmButton').click(function() {
	        $('#confirmationLayer').hide();
	        $('#confirmationLayer p').text("");
	        $('#confirmButton').off('click');
	        location.reload();
	    }); 
	}
	
	if("${write_error_message}" != null && "${write_error_message}" != ''){
		$('#confirmationLayer').show();
		$('#confirmationLayer p').text('${write_error_message}');
		
		$('#confirmButton').click(function() {
	        $('#confirmationLayer').hide();
	        $('#confirmationLayer p').text("");
	        $('#confirmButton').off('click');
	        location.reload();
	    }); 
	}
	var ImgName = "${InquiryVO['이미지']}";
	if(ImgName){
		  const fileNameDisplay = document.getElementById("fileName");
		  fileNameDisplay.innerHTML = ImgName + "<button class=\"Xbutton\" type=\"button\" onclick=\"deleteFileName()\">"+"<i class=\"fas fa-times\"></i></button>";
	}
	
	
});



function displayFileName() {
    const fileInput = document.getElementById("file");
    const fileNameDisplay = document.getElementById("fileName");
    const fileOriginalIMGNAME = document.getElementById("이미지");
    if (fileInput.files.length > 0) {
    	var fileName = fileInput.files[0].name;
    	fileNameDisplay.innerHTML = fileName + 
    	    "<button class=\"Xbutton\" type=\"button\" onclick=\"deleteFileName()\">"+"<i class=\"fas fa-times\"></i></button>";
    	    
    	fileOriginalIMGNAME.value = fileName;
    } else {
    	fileNameDisplay.textContent = "";
    	fileOriginalIMGNAME.value = "";
    }
}

function deleteFileName(){
	$("#fileName").html('');
	$("#file").val('');
	$("#이미지").val('');
}

function inquirySubmit(){
	 var mode = "${mode}";
	 var question = (mode == 'new')?'작성하시겠습니까?':'수정하시겠습니까?';
	 $('#confirmCancelLayer').show();
	 $('#confirmCancelLayer p').text(question);
	 
	 $('#confirmButton2').click(function() {
	      $('#confirmCancelLayer').hide();
	      $('#confirmButton2').off('click');      
	      $("#inquireForm")[0].submit();
	  });
	    
	  deleteLayer(); 
	  return false;
}

</script>

 <div class="main-content">
        <div class="sub-title">
            <h2>1:1 문의하기</h2>
            <div class = "float-right custom-button">
				<a href="<c:url value = "/myPage/inquiryList"/>">목록</a>
			</div>
            <p>오류사항이나 잘못된 곳이 있을시 여기서 작성할수 있습니다.</p>
        </div>
        <div class="Boards-content">
        	<form:form id="inquireForm" action="/myPage/inquiryWrite" enctype="multipart/form-data" class="needs-validation mb-2"  modelAttribute="InquiryVO" method="post" onsubmit="return inquirySubmit();">
			    <form:input path="ID" type="hidden"/>
			    <input type="hidden" name="mode" value="${mode}">
			    
			    <div class="content-title">제목</div>			   
			    <form:input path="TITLE" class="content-summary" placeholder="제목을 입력해주세요" required="required" />	
			    <div class="invalid-feedback">제목을 입력해주세요.</div>	    
			    
			    <div class="content-title" style="margin-top:5px;">질문</div>
			    <form:textarea class="inquiryNote" path="질문" placeholder="질문을 입력해주세요" required="required"></form:textarea>
				
				<label for="file" class="inquiry-file-upload">
				   <i class="fas fa-save"></i> 이미지 업로드
				</label>
				<input id="file" name="file" type="file" accept=".jpg, .jpeg, .png" onchange="displayFileName()" />
				<form:input type="hidden" path="이미지"/>
				<div class="file-name mb-2" id="fileName"></div>
			
				<div class="write-button">
			        <button type="submit">
			        <c:if test="${mode eq 'new'}">
			       		 작성
			        </c:if>
			         <c:if test="${mode ne 'new'}">
			       		 수정
			        </c:if>
			        </button>
			    </div>
			</form:form>        	
        </div>
    </div>