<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%> 

<script>
// 네이버 스마트 에디터
/* var oEditors = []; 
smartEditor2 = function() {
    nhn.husky.EZCreator.createInIFrame({
        oAppRef: oEditors, 
        elPlaceHolder: "CONTENT",
        sSkinURI: "/resources/admin/smartEditor2/SmartEditor2Skin_ko_KR.html",
        fCreator: "createSEditor2"
    });
};

$(document).ready(function() {
    smartEditor2();
}); */

/* function formSubmit() {
	oEditors.getById["CONTENT"].exec("UPDATE_CONTENTS_FIELD", []); // 에디터 내용 반영
	return true;
} */

var fileArray = []; //insert,update 할때 사용
var imsiArray = []; // 이미지를 업로드 할때 이미지 이름들이 imsi 배열로도 들어 오고 만약 창을 닫을때 imsiArray 안에있는 파일이름들만 삭제됨
$(document).ready(function() {
	
	if("${write_ok_message}" != null && "${write_ok_message}" != ''){
		  opener.location.reload();
	}
	
	var content = "${fn:escapeXml(noticeVO['CONTENT'])}";
	var mode = "${mode}";
    var multimedia = "${noticeVO['멀티미디어']}";

    
    if (content != null && content != "") {
    	content = content.replace(/&lt;/g, '<')
       					 .replace(/&gt;/g, '>')
        				 .replace(/&#034;/g, '"');
    	//console.log(content);
        $('#CONTENT').summernote('code', content);
    }
    
    if (mode == "modify"){
    	$('#CONTENT').summernote('destroy'); 	
    }
    
    $('#CONTENT').summernote({
        height: 300, 
        minHeight: null, 
        maxHeight: null, 
        focus: true,
        lang: "ko-KR",
        placeholder: '내용을 입력해주세요',
        callbacks: {
            onImageUpload: function(files) {    
                	uploadSummernoteImageFile(files[0], this);
            },
            onMediaDelete: function ($target, editor, $editable) {
            	
                if (confirm('이미지를 삭제 하시겠습니까?')) {
                    var deletedImageUrl = $target.attr('src').split('/').pop(); 
                    deleteSummernoteImageFile(deletedImageUrl);
                }else{
                	setTimeout(function() {
                        $('#CONTENT').summernote('insertNode', $target[0]);
                     }, 0);
                }
            },
            onPaste: function(e) {
                var clipboardData = e.originalEvent.clipboardData;
                if (clipboardData && clipboardData.items && clipboardData.items.length) {
                    var item = clipboardData.items[0];
                    if (item.kind === 'file' && item.type.indexOf('image/') !== -1) {
                        e.preventDefault();
                    }
                }
            }
        }         
    });
    

    if (mode == "modify" && multimedia != null && multimedia != "") {
        fileArray = multimedia.split(",");
    }
    
    console.log("수정버튼 누른상태 : ",fileArray);  
    
});

var isFormSubmitting = false; // 폼 제출 여부를 추적하는 boolean

function formSubmit() {
    $("#멀티미디어").val(fileArray.join(",")); 
    isFormSubmitting = true; 
    return true; 
}

$(window).on('beforeunload', function () { 
    if (imsiArray && imsiArray.length > 0 && !isFormSubmitting) {
        deleteImageFileByClose(); 
    }
});

function uploadSummernoteImageFile(file, editor) {
	var data = new FormData();
	data.append("file", file);
	data.append("id","${noticeVO['ID']}");
	data.append("mode","${mode}");
	//data.append("fileArray",fileArray.join(","));
	//console.log("파일 배열 : ",fileArray.join(","));
	$.ajax({
		data : data,
		type : "POST",
		url : "/admin/store/uploadSummernoteImageFile",
		contentType : false,
		processData : false,
		success : function(data) {
			//uuid 파일이름을 배열에 담아야함
        	fileArray.push(data.fileName.trim());
			//임시 배열에 파일 이름들을 저장함
        	imsiArray.push(data.fileName.trim());
        	//항상 업로드된 파일의 url이 있어야 함
			$(editor).summernote('insertImage', data.url);
		}
	});
}


function deleteImageFileByClose() {
    $.ajax({
        url: '/admin/store/deleteImageByClose',
        type: 'POST',
        data: {
        	imsiArray: imsiArray
        },
        success: function(response) {
         	console.log('이미지 삭제 성공');
        },
        error: function() {
            console.log('서버 오류 발생');
        }
    });
}


function deleteSummernoteImageFile(fileName) { // 파일 삭제 버튼 클릭시 해당 메서드 실행
	fileArray = fileArray.filter(function(item) {	// 삭제시 fileArray에 있는 파일이름 삭제
       return item != fileName;
    });
	//var id = "${noticeVO['ID']}";
	//var array = fileArray.join(",");
	var mode = "${mode}";
	console.log('fileArray 업데이트:', fileArray);
	
    $.ajax({
        url: '/admin/store/deleteImage',
        type: 'POST',
        data: {
            fileName: fileName,
            mode:mode
        },
        success: function(response) {
            if (response.responseCode === 'success') {
                console.log('이미지 삭제 성공');
                if(mode == "modify"){ // 2024-11-08 수정
                	$("#noticeForm").submit();	
                }
            } else {
                console.log('이미지 삭제 실패: ' + response.message);
            }
        },
        error: function() {
            console.log('서버 오류 발생');
        }
    });
}

</script>

<div class="container">
    <div class="widget-box border mx-auto width-custom">
        <div class="widget-title d-flex justify-content-between align-items-center">
            <span>공지사항 ${mode eq 'new' ? '등록' : '수정'}</span>
            <button id="toggleBtn1" class="btn btn-link" data-toggle="collapse" data-target="#widgetBody1" aria-expanded="true" aria-controls="widgetBody1">
                <i class="fas fa-chevron-up"></i>
            </button>
        </div>
        
        <div id="widgetBody1" class="collapse show">
            <div class="widget-content">
                <div class="clearfix text-center">
                    <!-- form:form 태그 사용 -->
           			<form:form id="noticeForm" action="/admin/store/noticeWrite" method="post" modelAttribute="noticeVO" class="needs-validation mb-2" onsubmit="return formSubmit();">
						<form:input path="ID" type="hidden"/>
						<form:input path="멀티미디어" type="hidden"/>	
						<input type="hidden" name="mode" value="${mode}">
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="TITLE">제목 :</label>
					        <div class="col-9">
					            <form:input path="TITLE" id="TITLE" type="text" class="form-control" placeholder="제목을 입력하세요" required="true"/>
					            <div class="invalid-feedback">제목을 입력해주세요.</div>
					        </div>
					    </div>
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="저자">저자 :</label>
					        <div class="col-9">
					            <form:input path="저자" id="저자" type="text" class="form-control" placeholder="저자를 입력하세요" required="true"/>
					            <div class="invalid-feedback">저자를 입력해주세요.</div>
					        </div>
					    </div>                                
					    
					    <div class="form-group row">
						    <label class="col-2 col-form-label" for="CONTENT">내용 :</label>
						    <div class="col-9">
						        <textarea name="CONTENT" id="CONTENT" class="form-control" placeholder="내용을 입력하세요"></textarea> <!-- style="width:100%;" -->
						        <div class="invalid-feedback">내용을 입력해주세요.</div>
						    </div>
						</div>
				    
					    
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="우선순위">우선순위 :</label>
					        <div class="col-3">
					            <form:input path="우선순위" id="우선순위" type="text" class="form-control" placeholder="우선순위를 입력하세요" required="true"/>
					            <div class="invalid-feedback">우선순위를 입력해주세요.</div>
					        </div>
					    </div> 
					    
						<div class="form-group row">
								<label class="col-2 col-form-label">활성화 :</label>
								<div class="col-3" style="white-space: nowrap;">
									<form:select path="활성화">
										<form:option value="y">활성</form:option>
										<form:option value="n">비활성</form:option>
									</form:select>
								</div>
						</div>
						
						<c:if test="${mode eq 'modify'}">
						    <div class="form-group row">
						        <label class="col-2 col-form-label" for="등록일">등록일 :</label>
						        <div class="col-3">
						            <form:input path="등록일" id="등록일" type="hidden" readonly="true" />					            
						        	<fmt:formatDate value="${noticeVO['등록일']}" pattern="yyyy-MM-dd" var="formattedDate1" />
						        	<input class="form-control" value="${formattedDate1}" readonly="true"/>
						        </div>
						        
						        <label class="col-2 col-form-label" for="수정일">수정일 :</label>
						        <div class="col-3">
						            <form:input path="수정일" id="수정일" type="hidden" readonly="true"/>				             			            
						        	<fmt:formatDate value="${noticeVO['수정일']}" pattern="yyyy-MM-dd" var="formattedDate2" />
						        	<input class="form-control" value="${formattedDate2}" readonly="true"/>
						        </div>
						    </div>
					    </c:if>         
					    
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