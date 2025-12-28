<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    

<html lang="ko">
<head>	
<style>
  body {
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
}

header {
    background: #f8f9fa;
    padding: 10px;
    position: fixed;
    width: 100%;
    top: 0;
    left: 0;
    z-index: 900; /* 헤더가 다른 콘텐츠 위에 있도록 설정 원래:1000 */
}

footer {
    background: #f8f9fa;
    padding: 10px;
    position: relative; /*fixed*/
    width: 100%;
    bottom: 0;
    left: 0;
    z-index: 1000; /* 푸터가 다른 콘텐츠 위에 있도록 설정 */
}

.container {
    max-width: 500px;
    margin: 90px auto 60px auto; /* auto 값을 사용하면 가로로 중앙 정렬됩니다 */
    padding: 15px;
    border-radius: 5px;
    flex-direction: column; /* 세로로 쌓이도록 설정 */
    justify-content: center; /* 수직 방향에서 중앙 정렬 */
    align-items: center; /* 수평 방향에서 중앙 정렬 */
    background-color: #f9f9f9; /* 배경색 선택사항 */
    min-height: 70vh; /*75vh*/
}



.sidebar {
    width: 230px;
    background-color: #f8f9fa;
    padding: 15px;
    position: fixed; 
    top: 60px; /* 헤더 높이만큼 위치 조정 */
    bottom: -100px; /* 푸터 높이만큼 위치 조정 원래 60px */
    left: 0;
    z-index: 500; /* 사이드바가 헤더보다는 아래, 메인 콘텐츠보다는 위에 있도록 설정 */
}

main {
	
    /* margin-left: 260px; */ /* 사이드바 너비만큼 여백 추가 */
    /* margin-left: 400px; */
    padding: 15px;
    flex: 1;
}
/* 위젯 박스 */
.widget-box {
    background: #f8f9fa; /* 밝은 배경 */
    border: 2px solid #e3e6f0; /* 은은한 테두리 */
    border-radius: 5px; /* 둥근 모서리 */
    padding: 15px; /* 안쪽 여백 */
    margin-bottom: 20px; /* 아래쪽 여백 */
}

.mh-300{
	min-height: 300px;
}

.font-large-notFound {
    font-size: 1.6rem;
    font-weight: bolder;
    display: flex;               
    justify-content: center;    
    align-items: center;        
    height: 31vh;            
}



.AdminLog-custom {
    border: 2px solid #ccc;
    padding: 10px;           
    font-size: 14px;          
    font-family: Arial, sans-serif; 
    line-height: 1.5;         
    background-color: #f9f9f9; 
    color: #333;             
    border-radius: 5px;      
    resize: none;
    min-height: 300px;
    overflow-y: auto;
}

/* 위젯 제목 */
.widget-title {
    font-size: 16px;
    font-weight: bold;
    margin-bottom: 15px;
    display: flex;
    justify-content: space-between; /* 제목과 버튼 사이의 여백을 조정 */
    align-items: center; /* 수직 정렬 */
    color: #3366FF;
}

/* 위젯 본문 */
.widget-body {
    padding: 10px;
    background: #ffffff;
    border-top: 1px solid #e3e6f0;
}

/* Form 그룹 */
.form-group {
    margin-bottom: 20px;
}

.sideButton {
    margin-bottom: 5px;
    margin-left: 0.6%;
}

.form-group label {
    font-weight: bold;
    margin-bottom: 5px;
    display: block;
}

/* 입력 필드 */
.form-group input,
.form-group select,
.form-group textarea {
    width: 100%;
    padding: 10px;
    border: 1px solid #ced4da;
    border-radius: 4px;
    background: #fff;
    box-shadow: inset 0 1px 2px rgba(0, 0, 0, 0.075);
    font-size: 14px;
}

/* 버튼 스타일 */
.btn {
    padding: 10px 15px;
    border-radius: 4px;
    font-size: 14px;
    font-weight: bold;
}

.btn-primary {
    background-color: #4e73df;
    border: none;
    color: #fff;
}

.btn-primary:hover {
    background-color: #375ab6;
    color: #fff;
}

.btn-navy {
    background-color: #000080  !important; 
    border-color: #000080  !important; 
    color: white !important; 
}

.btn-navy:hover {
   	background-color: #000080  !important; 
    border-color: #000080  !important; 
}

.btn-white-blue {
    background-color: #4B89DC !important; /* 밝은 파란색 */
    border-color: #4B89DC !important; 
    color: white !important; 
}

.btn-white-blue:hover {
    background-color: #4B89DC !important; /* 조금 더 밝은 파란색으로 변경 */
    border-color: #4B89DC !important; 
}




/* 테이블 스타일 */
.table {
    width: 100%;
    margin-bottom: 20px;
    border-collapse: collapse;
}

/* 입력 필드 유효성 검사 메시지 */
.invalid-feedback {
    color: #e74a3b;
    font-size: 12px;
}

/* 섹션 타이틀 */
.section-title {
    font-size: 18px;
    font-weight: bold;
    margin-bottom: 10px;
    border-bottom: 2px solid #e3e6f0;
    padding-bottom: 5px;
}

/* 네비게이션 바 */
.navbar {
    background-color: #4e73df;
    padding: 10px;
}

.navbar-brand {
    color: #fff;
    font-size: 18px;
    font-weight: bold;
}

.navbar-nav .nav-item .nav-link {
    color: #fff;
    margin-left: 15px;
}

.navbar-nav .nav-item .nav-link:hover {
    color: #d1d3e2;
}

/* 카드 컴포넌트 */
.card {
    border: 1px solid #e3e6f0;
    border-radius: 5px;
    padding: 15px;
    background-color: #fff;
    margin-bottom: 20px;
}

.card-header {
    font-weight: bold;
    font-size: 16px;
    border-bottom: 1px solid #e3e6f0;
    margin-bottom: 10px;
}

.card-body {
    padding: 15px;
}

/* 페이징 스타일 */
.pagination {
    display: flex;
    padding-left: 0;
    list-style: none;
    border-radius: 0.25rem;
    justify-content: center;
}

.pagination li a {
    padding: 8px 12px;
    margin-left: -1px;
    color: #4e73df;
    border: 1px solid #ddd;
    text-decoration: none;
}

.pagination li a:hover {
    background-color: #f8f9fc;
    color: #4e73df;
}

.pagination .active a {
    background-color: #4e73df;
    color: white;
}

.width-custom{
	width: 99%!important;
}

/* active 클래스 커스터마이징 */
.list-group-item.active {
    background-color: transparent !important; 
    color: inherit; 
    font-weight: bold; 
    position: relative; /* 화살표 아이콘을 위한 위치 설정 */
}

.list-group-item.active::before {
    content: "\2192"; /* 화살표 아이콘 (→) */
    position: absolute;
    left: -20px;
    top: 50%;
    transform: translateY(-50%);
    font-size: 18px;
    color: #007bff; /* 화살표 색상 */
}


/* 상위 그룹 스타일 */
.group-header {
  font-weight: bold;
  background-color: #d9edf7; /* 밝은 파란색 배경 */
  color: #31708f;
  padding: 10px;
  border-bottom: 1px solid #bce8f1;
}

/* 하위 그룹 스타일 */
.sub-list-group .list-group-item {
  padding-left: 20px; 
  background-color: #f5f5f5; 
  border-left: 3px solid #d9edf7;
}

.sub-list-group .list-group-item a {
  margin-left: 18% !important;,
  color: #337ab7;
}

/* 하위 그룹 아이템 활성화 상태 */
.sub-list-group .list-group-item.active {
  background-color: #337ab7;
  color: #fff;
}


.data-count{
	color: black; 
	font-weight: 400;
	font-size : 15px;
	padding-left: 0px !important;
}

.searchText{
	width: 100% !important;  
	height: 2.5rem !important;
}

.modal {
    z-index: 980 !important;
}

.modal-backdrop {
    z-index: 950 !important;
}
/*로그*/

.log-container {
    max-height: 300px;
    overflow-y: auto;  
    overflow-x: hidden; 
    padding: 10px;   
    border: 1px solid #ccc; /* 경계를 추가하여 시각적으로 구분 */
}


.log-item {
    border-bottom: 1px solid #ddd;
    padding: 10px 0;
    font-size: 16px;
    line-height: 1.6;
}

.log-date {
    font-weight: bold;
    color: #4a4a4a;
}

.log-role {
    font-weight: bold;
    color: #2d6a4f;
}

.log-name {
    font-style: italic;
    color: #4a90e2;
}

.log-location {
    color: #ff7f50;
}

.log-action {
    color: #d9534f;
    font-weight: bold;
}

.log-item:before {
    content: "•";
    color: #999;
    display: inline-block;
    margin-right: 8px;
    font-size: 20px;
}




</style>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<meta name="_csrf" content="${_csrf.token}"/>
	
	<!-- jQuery -->
	<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
	<!-- blockUI 로드 -->
	<script src="<c:url value='/resources/admin/js/jquery.blockUI.js'/>"></script>
	
	<!-- Popper.js (Bootstrap에서 툴팁/드롭다운 등 기능을 위해 필요함) -->
	<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
	<!-- Bootstrap JS -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
	
	 <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    
    <!-- 부트스트랩 버전3 -->
    <!-- <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css"> -->
    <!-- Font Awesome (아이콘 사용을 위한 선택 사항) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
    
    <!-- 비크립트 암호화 -->
	<script src="https://cdnjs.cloudflare.com/ajax/libs/bcrypt.js/5.0.1/bcrypt.min.js"></script>
	
	<!-- jQuery UI CSS -->
	<link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
	<!-- jQuery UI JS -->
	<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.min.js"></script>
	<script src="https://cdnjs.cloudflare.com/ajax/libs/jqueryui/1.12.1/i18n/datepicker-ko.js"></script>
	
	<script src="https://cdn.jsdelivr.net/npm/chart.js@2.8.0"></script>
	<script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-datalabels@0.7.0"></script>
	
	
	<%-- <!-- 스마트에디터 CSS -->
	<link rel="stylesheet" href="<c:url value='/resources/admin/smartEditor2/css/ko_KR/smart_editor2.css'/>">
	<!-- 스마트에디터 JavaScript -->
	<script type="text/javascript" src="<c:url value='/resources/admin/smartEditor2/js/service/HuskyEZCreator.js'/>"></script> --%>
	
	<!-- Summernote CSS & JS -->
	<script src="<c:url value='/resources/admin/summernote/summernote.min.js'/>"></script>
	<script src="<c:url value='/resources/admin/summernote/lang/summernote-ko-KR.js' />"></script>
	<link href="<c:url value='/resources/admin/summernote/summernote.min.css'/>" rel="stylesheet">
	

	
	
	
<!-- 필요한 추가 스크립트나 스타일 추가 -->
<script type="text/javascript">
$(document).ready(function() {
		
		var csrfToken = $("meta[name='_csrf']").attr("content");
	    $.ajaxSetup({
	        headers: {
	            'X-CSRF-TOKEN': csrfToken
	        }
	    });
	    
	    $("form").on("submit", function(event) {
	        addCsrfTokenToForm(this);
	    });
	    
	    //스프링 시큐리티에서 Ajax 요청이나 form 태그를 직접 사용할 때는 CSRF 토큰을 수동으로 추가해야 하지만, form:form에서는 자동으로 처리됨	
	
	    if ($('.list-group-item.active').length > 0) {
	        $('.list-group-item.active').closest('.collapse').addClass('show');
	    }
	    
	    $('#pageUnit').change(function(){
	        var selectValue = $(this).val();
	        location.href = "${currentURI}?pageUnit=" + selectValue;
	    });
	    
	     //isNaN(page)는 page가 숫자가 아니면 true 임
	    $('#goToPage').on('keydown', function(event){
	        if (event.keyCode === 13) {
	            var page = parseInt($(this).val());	        
	            if (page !== '' && !isNaN(page) && page > 0) {
	                var pageUnit = "${searchVO['pageUnit']}";
	                var currentURI = "${currentURI}";
	                var q = "${searchVO['q']}";
	                var qw = "${searchVO['qw']}";
	                var gubun = "${searchVO['gubun']}";
	                var gubun2 = "${searchVO['gubun2']}";
	                var gubun3 = "${searchVO['gubun3']}";
	                var gubun5 = "${searchVO['gubun5']}";
	                var totalPage = parseInt("${searchVO['totalPage']}");             
	                
	                if(page > totalPage){ // 페이지가 전체건수보다 클수도있으니까
	                  page = totalPage;	
	                }
	                    
	                var url = currentURI + "?pageUnit=" + pageUnit + "&page=" + page
	                + ((qw !== '' && qw !== 'null') ? "&qw=" + qw : "")
	                + ((q !== '' && q !== 'null') ? "&q=" + encodeURIComponent(q) : "")
	                + ((gubun !== '' && gubun !== 'null') ? "&gubun=" + encodeURIComponent(gubun) : "")
	                + ((gubun2 !== '' && gubun2 !== 'null') ? "&gubun2=" + encodeURIComponent(gubun2) : "")
	                + ((gubun3 !== '' && gubun3 !== 'null') ? "&gubun3=" + encodeURIComponent(gubun3) : "")
	                + ((gubun5 !== '' && gubun5 !== 'null') ? "&gubun5=" + encodeURIComponent(gubun5) : "");
	                
	                window.location.href = url;
	            }
	        }
	    });
	    
});

function addCsrfTokenToForm(form) {
    var csrfName = $("meta[name='_csrf']").attr("name");
    var csrfToken = $("meta[name='_csrf']").attr("content");

    if ($(form).attr("method").toUpperCase() == "POST") {
        $(form).append($("<input>", {
            type: "hidden",
            name: csrfName,
            value: csrfToken
        }));
    }
}


function deleteByMulti(){
	var ids = $(".data-checkbox input:checkbox:checked").map(function(){
		return this.value;
	}).get();	
	
	if (ids == null || ids.length == 0) {
		alert("삭제할 데이터를 선택해주세요");
		return false;
	}
	_goDeleteByMulti(ids);
}

function goDeleteByMulti(ids, url) {
    if (confirm("선택한 항목을 삭제하시겠습니까")) {
    	$.blockUI({message: '<div><img src="<c:url value='/resources/admin/images/Loading.gif'/>" width="50px"/></div>'});
        $.ajax({
            url: url,         
            method: 'POST',            
            data: { ids: ids },  
            dataType: 'text',        
            success: function(response) {	       
                alert(response);
                self.location.reload();
            },
            error: function(xhr, status, error) {       
                alert(xhr + " : " + status + " : " + error);
            },
            complete: function() {
            	$.unblockUI();
            }
        });
    }
}

function goDeleteByOne(id,url){
	 if (confirm("삭제하시겠습니까")) {
			$.blockUI({message: '<div><img src="<c:url value='/resources/admin/images/Loading.gif'/>" width="50px"/></div>'});
	        $.ajax({
	            url: url,         
	            method: 'POST',            
	            data: { id: id },  
	            dataType: 'text',        
	            success: function(response) {	       
	                alert(response);
	                self.location.reload();
	            },
	            error: function(xhr, status, error) {       
	                alert(xhr + " : " + status + " : " + error);
	            },
	            complete: function() {
	            	$.unblockUI();
	            }
	        });
		 
	 }
}

function excelDownloadMulti(){
	var ids = $(".data-checkbox input:checkbox:checked").map(function(){
		return this.value;
	}).get();	
	
	if (ids == null || ids.length == 0) {
		alert("다운로드할 데이터를 선택해주세요");
		return false;
	}
	_excelDownload(ids);
}


function excelDownload(ids, url) {
    if (confirm("액셀다운로드를 하시겠습니까?")) {
        $.blockUI({ message: '<div><img src="<c:url value="/resources/admin/images/Loading.gif"/>" width="50px"/></div>' });       
        $("#ids").val(ids);
        $("#downloadForm").attr("action", url);
        $("#downloadForm").submit();
        $.unblockUI();
    }
}

function statExcelDownload(mode){
	 if (confirm("액셀다운로드를 하시겠습니까?")) {
	        $.blockUI({ message: '<div><img src="<c:url value="/resources/admin/images/Loading.gif"/>" width="50px"/></div>' });       
	        $("#mode").val(mode);
	        $("#statExcelDownload").submit();
	        $.unblockUI();
	 }
}

function allCheck() {
    $('table tbody input[type="checkbox"]').each(function() {
        $(this).prop('checked', true);
    });
}

function allNotCheck(){
	 $('table tbody input[type="checkbox"]').each(function() {
	        $(this).prop('checked', false);
	 });
}


function MultipartSubmit(e) { // multipart/form-data 가 들어간 form은 action에 해당 토큰값을 넣어줘야한다.
    var csrfName = $("meta[name='_csrf']").attr("name");
    var csrfToken = $("meta[name='_csrf']").attr("content");
   
    if ($(e.target).attr("enctype") === "multipart/form-data") {
        var action = $(e.target).attr("action");
        var modifyAction = action + "?" + csrfName + "=" + csrfToken;
        $(e.target).attr('action', modifyAction);
    }
    
    return true;
}

</script>

</head>
<form id="downloadForm" method="post" action="" style="display: none;"> <!-- 선택다운로드 -->
	<input type="hidden" name="ids" id="ids" value="">
</form>

</html>
