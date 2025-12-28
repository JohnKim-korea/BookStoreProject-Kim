<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>     
    
    
<script>
var fileArray = []; //insert,update 할때 사용
var imsiArray = []; // 이미지를 업로드 할때 이미지 이름들이 imsi 배열로도 들어 오고 만약 창을 닫을때 imsiArray 안에있는 파일이름들만 삭제됨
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
	
	var content = "${fn:escapeXml(boardVO['CONTENT'])}";
	var mode = "${mode}";
    var multimedia = "${boardVO['멀티미디어']}";

    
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
        popover: {
            image: [
                ['custom', ['resizeFull', 'resizeHalf', 'resizeQuarter', 'floatLeft', 'floatRight', 'floatNone']]
            ]
        },
        callbacks: {
            onImageUpload: function(files) {    
                uploadSummernoteImageFile(files[0], this);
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
});


var isFormSubmitting = false; // 폼 제출 여부를 추적하는 boolean

function formSubmit() {
    var CONTENT = $("#CONTENT").val();
    var mode = "${mode}";
    var question = (mode == 'new') ? "작성하시겠습니까?" : "수정하시겠습니까?";
    // 내용 확인
    if (CONTENT == null || CONTENT == "") {
        $("#confirmationLayer").show();
        $('#confirmationLayer p').text('내용을 입력해주세요');
        
        $('#confirmButton').click(function() {
            $('#confirmationLayer').hide();
            $('#confirmationLayer p').text("");
            $('#confirmButton').off('click');
        });
        return false; // 내용 미입력 시 폼 제출하지 않음
    }
    // 작성 확인 레이어 표시
    $('#confirmCancelLayer').show();
    $('#confirmCancelLayer p').text(question);
	
    // 확인 버튼 클릭 시
    $('#confirmButton2').click(function() {
    	 isFormSubmitting = true;
        $("#멀티미디어").val(fileArray.join(",")); 
        $('#confirmCancelLayer').hide();
        $('#confirmButton2').off('click');
        $("#boardForm")[0].submit(); // 강제 서브밋
    });
    
    deleteLayer(); 
    return false;
}



$(window).on('beforeunload', function () { 
    if (imsiArray && imsiArray.length > 0 && !isFormSubmitting) {
        deleteImageFileByClose(); 
    }
});

function uploadSummernoteImageFile(file, editor) {
	var data = new FormData();
	data.append("file", file);
	//data.append("id","${boardVO['ID']}");
	data.append("mode","${mode}");
	//data.append("fileArray",fileArray.join(","));
	//console.log("파일 배열 : ",fileArray.join(","));
	$.ajax({
	    data: data,
	    type: "POST",
	    url: "/freeBoard/uploadSummernoteImageFile",
	    contentType: false,
	    processData: false,
	    success: function(data) {
	        fileArray.push(data.fileName.trim());
	        imsiArray.push(data.fileName.trim());
	        $(editor).summernote('insertImage', data.url);
	    },
	    error: function(xhr, status, error) {
	        console.log("AJAX 요청 오류:", status, error);
	        alert("이미지 업로드 중 문제가 발생했습니다.");
	    }
	});
}


function deleteImageFileByClose() {
    $.ajax({
        url: '/freeBoard/deleteImageByClose',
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
	var mode = "${mode}";
	console.log('fileArray 업데이트:', fileArray);
	
    $.ajax({
        url: '/freeBoard/deleteImage',
        type: 'POST',
        data: {
            fileName: fileName,
            mode:mode
        },
        success: function(response) {
            if (response.responseCode === 'success') {
                console.log('이미지 삭제 성공');
                if(mode == "modify"){
                  $("#boardForm").submit();	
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

/*
 onMediaDelete: function ($target, editor, $editable) { 
                // 삭제할 이미지 URL 저장
                var deletedImageUrl = $target.attr('src').split('/').pop(); 
                
                setTimeout(function() {
                    $('#CONTENT').summernote('insertNode', $target[0]);
                }, 0); // 이미지 삭제 지연

                // 레이어 표시
                $('#confirmCancelLayer').show();
                $('#confirmCancelLayer p').text('이미지를 삭제하시겠습니까?');

                // 확인 버튼 클릭 시 이미지 삭제
                $('#confirmButton2').off('click').on('click', function() {
                    deleteSummernoteImageFile(deletedImageUrl);
                    $target.remove(); 
                    $('#confirmCancelLayer').hide();
                });
                // 취소 버튼 클릭 시 레이어 닫기
                deleteLayer();
            }
 
 */
</script> 

    <div class="main-content">
        <div class="sub-title">
            <h2>자유게시판</h2>
            <div class = "float-right custom-button">
				<a href="<c:url value = "/freeBoard/myPage/freeBoardList"/>">목록</a>
			</div>
            <p>게시판을 작성하는 곳입니다.</p>
        </div>
        <div class="Boards-content">
        	<form:form id="boardForm" action="/freeBoard/myPage/freeBoardWrite" class="needs-validation mb-2" modelAttribute="boardVO" method="post" onsubmit="return formSubmit();">
			    <form:input path="ID" type="hidden"/>
			    <form:input path="멀티미디어" type="hidden"/>
			    <form:input path="조회수" type="hidden"/>
			    <input type="hidden" name="mode" value="${mode}">
			    
			    <div class="content-title">제목</div>			   
			    <form:input path="TITLE" class="content-summary" placeholder="제목을 입력해주세요" required="required" />	
			    <div class="invalid-feedback">제목을 입력해주세요.</div>	    
			    
			    <div class="content-title">내용</div>
			    <textarea class="note" id="CONTENT" name="CONTENT"></textarea>
			    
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



    