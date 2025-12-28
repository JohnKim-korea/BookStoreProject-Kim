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
	
	
	$("#file").change(function(e) {
	    var files = e.target.files;
	    if (files.length > 0) {
	        var file = files[0];
	        var fileName = file.name;           
	        $("#이미지").val(fileName); 

	        const reader = new FileReader();
	        reader.onload = function(event) {
	            $("#preview").attr("src", event.target.result);
	            $("#preview").show(); 
	        };
	        reader.readAsDataURL(file);
	        
	        $("#previewName span").text(fileName);
	        $("#removeFile").show();
	        
	    } else {
	        $("#preview").hide();
	    }
	});

	
	$("#removeFile").click(function() {
	    $("#file").val(''); // 파일 입력 필드 초기화
	    $("#preview").hide(); // 미리보기 숨기기
	    $("#previewName span").text(''); // 파일 이름 숨기기
	    $("#이미지").text('');
	    $("#이미지").val('');
	    $("#IMGNAME").val('');
	    $(this).hide(); // x 버튼 숨기기
	});
	
	// 페이지 로드 시 이미지가 있을 경우 미리보기 설정
    var image = $("#이미지").val();
	console.log("이미지 ",image);
    if (image != null && image != "") {
        var fStoreName = "${bookVO['IMGNAME']}";
        var fImgSrc = "/images/" + fStoreName;
        $("#preview").attr("src", fImgSrc);
        $("#이미지").text(image); 
        $("#previewName span").text(image);
        $("#preview").show(); 
        $("#removeFile").show();
    }
    
    // datePiker
    $("#PUB_DATE").datepicker({
    	 closeText: "Clear",
         currentText: "오늘",
    	 dateFormat: "yy-mm-dd",
         prevText: '이전',
         nextText: '다음',
         currentText: '오늘',
         closeText: '닫기',
         monthNames: ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
         monthNamesShort: ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
         dayNames: ['일', '월', '화', '수', '목', '금', '토'],
         dayNamesShort: ['일', '월', '화', '수', '목', '금', '토'],
         dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'],
         weekHeader: '주',
         firstDay: 0,
         showOtherMonths: true,
         showMonthAfterYear:true,
         changeYear: true, 
         changeMonth: true,
         isRTL: false
    });
    
    $("#todayBtn").on("click", function() {
        var today = $.datepicker.formatDate("yy-mm-dd", new Date());
        $("#PUB_DATE").datepicker("setDate", today); // 현재 날짜 설정
    });
    
});

</script>


<div class="container">
    <div class="widget-box border mx-auto width-custom">
        <div class="widget-title d-flex justify-content-between align-items-center">
            <span>도서 ${mode eq 'new' ? '등록' : '수정'}</span>
            <button id="toggleBtn1" class="btn btn-link" data-toggle="collapse" data-target="#widgetBody1" aria-expanded="true" aria-controls="widgetBody1">
                <i class="fas fa-chevron-up"></i>
            </button>
        </div>
        
        <div id="widgetBody1" class="collapse show">
            <div class="widget-content">
                <div class="clearfix text-center">
                    <!-- form:form 태그 사용 -->
           			<form:form action="/admin/store/bookWrite" enctype="multipart/form-data" method="post" modelAttribute="bookVO" class="needs-validation mb-2" onsubmit="return MultipartSubmit(event);">
						<form:input path="BOOK_ID" type="hidden"/>	
						<input type="hidden" name="mode" value="${mode}">
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="TITLE">제목 :</label>
					        <div class="col-9">
					            <form:input path="TITLE" id="TITLE" type="text" class="form-control" placeholder="제목을 입력하세요" required="true"/>
					            <div class="invalid-feedback">제목을 입력해주세요.</div>
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="AUTHOR">저자 :</label>
					        <div class="col-9">
					            <form:input path="AUTHOR" id="AUTHOR" type="text" class="form-control" placeholder="저자를 입력하세요" required="true"/>
					            <div class="invalid-feedback">저자를 입력해주세요.</div>
					        </div>
					    </div>                                
					   
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="PUBLISHER" style="white-space: nowrap;">출판사 :</label>
					        <div class="col-9">
					            <form:input path="PUBLISHER" id="PUBLISHER" type="text" class="form-control" placeholder="출판사를 입력하세요" required="true"/>
					             <div class="invalid-feedback">출판사를 입력해주세요.</div>                      
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="ISBN">시리얼넘버 :</label>
					        <div class="col-9">
					            <form:input path="ISBN" id="ISBN" type="text" class="form-control" placeholder="시리얼넘버를 입력하세요"/>
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="DESCRIPTION">도서설명 :</label>
					        <div class="col-9">
					            <form:textarea path="DESCRIPTION" id="DESCRIPTION" class="form-control" placeholder="도서설명을 입력하세요"/>
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="gubun">대분류 :</label>
					        <div class="col-9">
					            <form:input path="gubun" id="gubun" type="text" class="form-control" placeholder="대분류를 입력하세요" required="true"/>
					              <div class="invalid-feedback">대분류를 입력해주세요.</div>    
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="gubun2">중분류 :</label>
					        <div class="col-9">
					            <form:input path="gubun2" id="gubun2" type="text" class="form-control" placeholder="중분류를 입력하세요"/>
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="gubun3">세분류 :</label>
					        <div class="col-9">
					            <form:input path="gubun3" id="gubun3" type="text" class="form-control" placeholder="세분류를 입력하세요"/>
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="SEQ">순서 :</label>
					        <div class="col-3">
					            <form:input path="SEQ" id="SEQ" type="text" class="form-control" placeholder="순서를 입력하세요" required="true"/>
					            <div class="invalid-feedback">순서를 입력해주세요.</div>
					        </div>
					        
					        <label class="col-2 col-form-label" for="수량">수량 :</label>
					        <div class="col-3">
					            <form:input path="수량" id="수량" type="text" class="form-control" placeholder="수량를 입력하세요" required="true"/>
					            <div class="invalid-feedback">수량을 입력해주세요.</div>
					        </div>
					    </div> 
					    
					     <div class="form-group row">
					        <label class="col-2 col-form-label" for="gubun3">출판일 :</label>
					        <div class="col-3" style="white-space: nowrap;">
					            <form:input path="PUB_DATE" type="text" class="form-control" placeholder="YYYY-MM-DD"/>
					        </div>
					        <button type="button" id="todayBtn" class="btn btn-sm btn-navy" style="height: 33px;">오늘날짜</button>
					    </div>

						<div class="form-group row">
							<c:if test="${mode eq 'modify'}">
								<label class="col-2 col-form-label">추천여부 :</label>
								<div class="col-3" style="white-space: nowrap;">
									<form:select path="추천">
										<form:option value="y">Y</form:option>
										<form:option value="n">N</form:option>
									</form:select>
								</div>
							</c:if>
							
							<label class="col-2 col-form-label" for="PRICE">가격 :</label>
							<div class="col-3">
								<form:input path="PRICE" id="PRICE" type="text" class="form-control" placeholder="가격을 입력하세요" required="true" />
								<div class="invalid-feedback">가격을 입력해주세요.</div>
							</div>
						</div>
						
						<c:if test="${mode eq 'modify'}">
						    <div class="form-group row">
						        <label class="col-2 col-form-label" for="등록일">등록일 :</label>
						        <div class="col-3">
						            <form:input path="등록일" id="등록일" type="hidden" readonly="true" />					            
						        	<fmt:formatDate value="${bookVO['등록일']}" pattern="yyyy-MM-dd" var="formattedDate1" />
						        	<input class="form-control" value="${formattedDate1}" readonly="true"/>
						        </div>
						        
						        <label class="col-2 col-form-label" for="수정일">수정일 :</label>
						        <div class="col-3">
						            <form:input path="수정일" id="수정일" type="hidden" readonly="true"/>				             			            
						        	<fmt:formatDate value="${bookVO['수정일']}" pattern="yyyy-MM-dd" var="formattedDate2" />
						        	<input class="form-control" value="${formattedDate2}" readonly="true"/>
						        </div>
						    </div>
					    </c:if>         
					    
					    <!-- 이미지 업로드 -->
					     <div class="form-group row">
					        <label class="col-2 col-form-label">이미지 :</label>
					        <div class="col-5">
					            <form:input path="이미지" type="hidden"/>
					            <form:input path="IMGNAME" type="hidden"/>
					            <input id="file" name="file" type="file" accept=".jpg, .jpeg, .png"/>
					            <div id="fileImg" class="mt-2">
							        <img id="preview" src="" alt="미리보기 이미지" style="display:none; max-width: 50%; height: auto; margin-right: 48%;" />
							    </div>
							    <div id="previewName" class="mt-2" style="margin-right: 48%; white-space: nowrap;">
							    	<span class="mr-2"></span>
							    	<button type="button" id="removeFile" style="display: none; border: none; background: none; padding: 0;">
									    <img src="<c:url value='/resources/admin/images/x-icon.png'/>" width="20px" style="border: none;"/>
									</button>  
							    </div>
					        </div>
					    </div>
					    
					    
					    <button type="submit" class="btn btn-primary">${mode eq 'new' ? '등록' : '수정'}</button>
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
